import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/services/database/database_service.dart';
import 'package:stork/core/services/map_assets_server.dart';
import 'package:stork/core/services/tile_download_service.dart';
import 'package:stork/features/offline_maps/domain/tile_utils.dart';

void main() {
  final nativeOverrides = HttpOverrides.current;
  TestWidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = nativeOverrides;
  late Directory directory;
  late HttpServer server;
  late Map<String, String> originalUrls;
  const payload = [1, 2, 3];
  const tileOffset = 16384;
  final archive = Uint8List(tileOffset + payload.length)
    ..setAll(0, [...'PMTiles'.codeUnits, 3])
    ..setAll(96, [1, 1, 1, 1])
    ..setAll(127, [1, 0, 1, payload.length, 1])
    ..setAll(tileOffset, payload);
  ByteData.sublistView(archive)
    ..setUint64(8, 127, Endian.little)
    ..setUint64(16, 5, Endian.little)
    ..setUint64(56, tileOffset, Endian.little)
    ..setUint64(64, payload.length, Endian.little);

  Future<void> serve(HttpRequest request) async {
    final match = RegExp(r'bytes=(\d+)-(\d+)')
        .firstMatch(request.headers.value(HttpHeaders.rangeHeader)!)!;
    final start = int.parse(match[1]!);
    final end = int.parse(match[2]!);
    request.response
      ..statusCode = 206
      ..contentLength = end - start + 1
      ..add(Uint8List.sublistView(archive, start, end + 1));
    await request.response.close();
  }

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('stork-tile-download-');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => directory.path,
        );
  });
  tearDownAll(() async {
    await directory.delete(recursive: true);
  });
  setUp(() async {
    await DatabaseService.resetDatabase();
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    originalUrls = Map.of(MapAssetsServer.pmtilesUrls);
    for (final kind in ['openaip', 'protomaps', 'terrain']) {
      MapAssetsServer.pmtilesUrls[kind] =
          'http://127.0.0.1:${server.port}/$kind';
    }
  });
  tearDown(() async {
    await TileDownloadService.stopDownload();
    await server.close(force: true);
    MapAssetsServer.pmtilesUrls
      ..clear()
      ..addAll(originalUrls);
  });

  test('downloads all layers and retries a temporary server failure', () async {
    var failures = 0;
    server.listen((request) async {
      if (request.uri.path == '/protomaps' &&
          request.headers.value(HttpHeaders.rangeHeader) ==
              'bytes=16384-16386' &&
          failures++ == 0) {
        request.response.statusCode = 503;
        await request.response.close();
      } else {
        await serve(request);
      }
    });
    await DatabaseService.insertEmptyTiles({
      for (final kind in ['openaip', 'protomaps', 'terrain'])
        TileCoord(0, 0, 0, kind),
    });
    await TileDownloadService.startDownload();
    final counts = await DatabaseService.getTileCounts();
    expect(counts['downloaded'], 3);
    expect(counts['size'], 9);
    expect(failures, 2);
    expect(TileDownloadService.isDownloading, isFalse);
  });

  test('a failed layer interrupts another layer with a stalled body', () async {
    final stalled = Completer<void>();
    server.listen((request) async {
      final isTile =
          request.headers.value(HttpHeaders.rangeHeader) == 'bytes=16384-16386';
      if (request.uri.path == '/terrain' && isTile) {
        request.response
          ..statusCode = 206
          ..write('x');
        await request.response.flush();
        if (!stalled.isCompleted) stalled.complete();
      } else if (request.uri.path == '/protomaps' && isTile) {
        await stalled.future;
        request.response.statusCode = 503;
        await request.response.close();
      } else {
        await serve(request);
      }
    });
    await DatabaseService.insertEmptyTiles({
      for (final kind in ['openaip', 'protomaps', 'terrain'])
        TileCoord(0, 0, 0, kind),
    });
    await expectLater(
      TileDownloadService.startDownload().timeout(const Duration(seconds: 5)),
      throwsA(isA<HttpException>()),
    );
    expect(TileDownloadService.isDownloading, isFalse);
    await DatabaseService.clearMapData();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect((await DatabaseService.getTileCounts())['total'], 0);
  });

  test(
    'cancellation aborts a stalled request and a new run can succeed',
    () async {
      var stall = true;
      final started = Completer<void>();
      server.listen((request) async {
        if (stall) {
          request.response
            ..statusCode = 206
            ..write('partial');
          await request.response.flush();
          if (!started.isCompleted) started.complete();
        } else {
          await serve(request);
        }
      });
      await DatabaseService.insertEmptyTiles({TileCoord(0, 0, 0, 'protomaps')});
      final download = TileDownloadService.startDownload();
      await started.future;
      await TileDownloadService.stopDownload().timeout(
        const Duration(seconds: 2),
      );
      await download;
      expect(TileDownloadService.isDownloading, isFalse);
      expect((await DatabaseService.getTileCounts())['downloaded'], 0);
      stall = false;
      await TileDownloadService.startDownload();
      expect((await DatabaseService.getTileCounts())['downloaded'], 1);
    },
  );

  test('missing tiles remain skippable', () async {
    server.listen(serve);
    await DatabaseService.insertEmptyTiles({
      TileCoord(0, 0, 0, 'protomaps'),
      TileCoord(1, 0, 0, 'protomaps'),
    });
    await TileDownloadService.startDownload();
    expect((await DatabaseService.getTileCounts())['downloaded'], 2);
    expect(
      (await DatabaseService.getTile(1, 0, 0, 'protomaps'))!['type'],
      'none',
    );
  });
}
