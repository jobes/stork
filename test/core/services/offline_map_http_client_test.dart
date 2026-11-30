import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:stork/core/services/offline_map_http_client.dart';

void main() {
  final uri = Uri.parse('https://example.test/archive.pmtiles');

  test(
    'retries socket and TLS failures while preserving Range headers',
    () async {
      var attempts = 0;
      final client = OfflineMapHttpClient(
        retryDelay: Duration.zero,
        inner: MockClient((request) async {
          expect(request.headers['range'], 'bytes=127-129');
          attempts++;
          if (attempts == 1) throw const SocketException('Network unreachable');
          if (attempts == 2) {
            throw const HandshakeException('Handshake interrupted');
          }
          return http.Response.bytes([1, 2, 3], 206);
        }),
      );
      addTearDown(client.close);
      final response = await client.send(
        http.Request('GET', uri)..headers['Range'] = 'bytes=127-129',
      );
      expect(await response.stream.toBytes(), [1, 2, 3]);
      expect(attempts, 3);
    },
  );

  test('retries a failed body without exposing partial bytes', () async {
    var attempts = 0;
    final client = OfflineMapHttpClient(
      retryDelay: Duration.zero,
      inner: MockClient.streaming((request, body) async {
        attempts++;
        return http.StreamedResponse(
          attempts == 1
              ? (() async* {
                  yield [9];
                  throw http.ClientException('Connection reset');
                })()
              : Stream.value([1, 2, 3]),
          206,
        );
      }),
    );
    addTearDown(client.close);
    expect((await client.get(uri)).bodyBytes, [1, 2, 3]);
    expect(attempts, 2);
  });

  test(
    'retries temporary HTTP errors but leaves permanent errors alone',
    () async {
      for (final status in [503, 404]) {
        var attempts = 0;
        final client = OfflineMapHttpClient(
          retryDelay: Duration.zero,
          inner: MockClient((_) async {
            attempts++;
            return http.Response('', attempts == 1 ? status : 206);
          }),
        );
        addTearDown(client.close);
        expect((await client.get(uri)).statusCode, status == 503 ? 206 : 404);
        expect(attempts, status == 503 ? 2 : 1);
      }
    },
  );

  for (final status in [200, 404, 503]) {
    test(
      'cancels an unfinished HTTP $status body and preserves its status',
      () async {
        var attempts = 0;
        var cancellations = 0;
        final client = OfflineMapHttpClient(
          retryDelay: Duration.zero,
          inner: MockClient.streaming((request, body) async {
            attempts++;
            final responseBody = StreamController<List<int>>(
              onCancel: () => cancellations++,
            );
            return http.StreamedResponse(
              responseBody.stream,
              status,
              headers: {'content-length': '1000000000000'},
              reasonPhrase: 'Unexpected response',
            );
          }),
        );
        addTearDown(client.close);
        final response = await client
            .get(uri)
            .timeout(const Duration(seconds: 2));
        expect(response.statusCode, status);
        expect(response.bodyBytes, isEmpty);
        expect(response.reasonPhrase, 'Unexpected response');
        expect(response.headers['content-length'], '1000000000000');
        expect(attempts, status == 503 ? 3 : 1);
        expect(cancellations, attempts);
      },
    );
  }

  test(
    'cancels a transient error body before retrying a valid range',
    () async {
      var attempts = 0;
      var cancellations = 0;
      final client = OfflineMapHttpClient(
        retryDelay: Duration.zero,
        inner: MockClient.streaming((request, body) async {
          attempts++;
          if (attempts == 1) {
            return http.StreamedResponse(
              StreamController<List<int>>(onCancel: () => cancellations++)
                  .stream,
              503,
            );
          }
          return http.StreamedResponse(Stream.value([1, 2, 3]), 206);
        }),
      );
      addTearDown(client.close);
      final response = await client
          .get(uri)
          .timeout(const Duration(seconds: 2));
      expect(response.statusCode, 206);
      expect(response.bodyBytes, [1, 2, 3]);
      expect(attempts, 2);
      expect(cancellations, 1);
    },
  );

  test('permanent network failure stops after three attempts', () async {
    var attempts = 0;
    final client = OfflineMapHttpClient(
      retryDelay: Duration.zero,
      inner: MockClient((_) async {
        attempts++;
        throw const SocketException('Network unreachable');
      }),
    );
    addTearDown(client.close);
    await expectLater(client.get(uri), throwsA(isA<SocketException>()));
    expect(attempts, 3);
  });

  test('limits active native connections to four per host', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final gate = Completer<void>();
    final firstFour = Completer<void>();
    var active = 0;
    var peak = 0;
    server.listen((request) async {
      active++;
      if (active > peak) peak = active;
      if (active == 4 && !firstFour.isCompleted) firstFour.complete();
      await gate.future;
      active--;
      request.response
        ..statusCode = 206
        ..write('tile');
      await request.response.close();
    });
    final client = OfflineMapHttpClient();
    addTearDown(client.close);
    final downloads = Future.wait([
      for (var i = 0; i < 12; i++)
        client.get(Uri.parse('http://127.0.0.1:${server.port}/$i')),
    ]);
    await firstFour.future.timeout(const Duration(seconds: 2));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(peak, 4);
    gate.complete();
    expect((await downloads).length, 12);
    expect(peak, lessThanOrEqualTo(4));
  });

  test(
    'aborts and retries a stalled response body, then reports timeout',
    () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      var attempts = 0;
      server.listen((request) async {
        attempts++;
        request.response
          ..statusCode = 206
          ..write('partial');
        await request.response.flush();
        // Keep the body open until the client aborts it.
      });
      final client = OfflineMapHttpClient(
        requestTimeout: const Duration(milliseconds: 100),
        retryDelay: Duration.zero,
      );
      addTearDown(client.close);
      await expectLater(
        client.get(Uri.parse('http://127.0.0.1:${server.port}/')),
        throwsA(isA<TimeoutException>()),
      );
      expect(attempts, 3);
    },
  );

  test(
    'closing a download interrupts an in-flight response without retry',
    () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      final started = Completer<void>();
      var attempts = 0;
      server.listen((request) async {
        attempts++;
        request.response
          ..statusCode = 206
          ..write('partial');
        await request.response.flush();
        started.complete();
      });
      final client = OfflineMapHttpClient();
      addTearDown(client.close);
      final download = client.get(
        Uri.parse('http://127.0.0.1:${server.port}/'),
      );
      final stopped = expectLater(
        download,
        throwsA(isA<http.ClientException>()),
      );
      await started.future;
      client.close();
      await stopped.timeout(const Duration(seconds: 2));
      expect(attempts, 1);
    },
  );
}
