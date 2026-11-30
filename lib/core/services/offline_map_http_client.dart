import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

/// Bounded native transport for an offline download session.
///
/// Buffer each range before exposing it to PMTiles so a failed response body can
/// be retried without delivering partial or duplicate bytes to the decoder.
class OfflineMapHttpClient extends http.BaseClient {
  OfflineMapHttpClient({
    http.Client? inner,
    this.requestTimeout = const Duration(seconds: 60),
    this.retryDelay = const Duration(milliseconds: 300),
  }) : _inner =
           inner ??
           IOClient(
             HttpClient()
               ..maxConnectionsPerHost = 4
               ..connectionTimeout = const Duration(seconds: 15),
           );

  final http.Client _inner;
  final Duration requestTimeout;
  final Duration retryDelay;
  bool _closed = false;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    for (var attempt = 0; ; attempt++) {
      if (_closed) throw http.ClientException('Download stopped', request.url);
      final abort = Completer<void>();
      var timedOut = false;
      final timer = Timer(requestTimeout, () {
        timedOut = true;
        abort.complete();
      });
      final retry =
          http.AbortableRequest(
              request.method,
              request.url,
              abortTrigger: abort.future,
            )
            ..headers.addAll(request.headers)
            ..followRedirects = request.followRedirects
            ..maxRedirects = request.maxRedirects;
      try {
        final response = await _inner.send(retry);
        final List<int> bytes;
        if (response.statusCode == HttpStatus.partialContent) {
          bytes = await response.stream.toBytes();
        } else {
          // A server ignoring Range may send the entire planet archive. Cancel
          // unexpected bodies and leave status validation to PMTiles.
          await response.stream.listen(null).cancel();
          bytes = const [];
        }
        if (_closed) {
          throw http.ClientException('Download stopped', request.url);
        }
        if (_retryableStatus(response.statusCode) && attempt < 2) {
          // Retry only transient HTTP errors; PMTiles validates other statuses.
        } else {
          return http.StreamedResponse(
            Stream.value(bytes),
            response.statusCode,
            headers: response.headers,
            contentLength: bytes.length,
            reasonPhrase: response.reasonPhrase,
            request: request,
          );
        }
      } catch (error) {
        if (_closed) rethrow;
        if (attempt >= 2 || !_retryableError(error)) {
          if (timedOut) {
            throw TimeoutException(
              'Map range request timed out: ${request.url}',
              requestTimeout,
            );
          }
          rethrow;
        }
      } finally {
        timer.cancel();
      }
      await Future<void>.delayed(retryDelay * (attempt + 1));
    }
  }

  static bool _retryableStatus(int status) =>
      status == 408 || status == 429 || status >= 500 && status <= 599;

  static bool _retryableError(Object error) =>
      error is SocketException ||
      error is HandshakeException ||
      error is http.ClientException ||
      error is TimeoutException;

  @override
  void close() {
    _closed = true;
    _inner.close();
  }
}
