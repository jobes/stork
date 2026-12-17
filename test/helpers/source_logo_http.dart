import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

enum SourceLogoState { loading, failed }

/// Simulates a pending or failed request for online logos.
/// Tests never contact providers or depend on their current branding.
Future<void> withSourceLogos(
  SourceLogoState state,
  Future<void> Function() body,
) async {
  PaintingBinding.instance.imageCache.clear();
  PaintingBinding.instance.imageCache.clearLiveImages();
  final previous = debugNetworkImageHttpClientProvider;
  debugNetworkImageHttpClientProvider = () => _LogoClient(state);
  try {
    await body();
  } finally {
    debugNetworkImageHttpClientProvider = previous;
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
  }
}

class _LogoClient extends Fake implements HttpClient {
  _LogoClient(this.state);

  final SourceLogoState state;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    switch (state) {
      case SourceLogoState.loading:
        return Completer<HttpClientRequest>().future;
      case SourceLogoState.failed:
        throw const SocketException('Logo unavailable in test');
    }
  }
}

/// Supplies the same decoded PNG for each provider logo in loaded-state goldens.
class SourceLogoFixture extends ImageProvider<SourceLogoFixture> {
  SourceLogoFixture._(this._image);

  final ui.Image _image;

  static Future<SourceLogoFixture> decode() async {
    // A synthetic 32 × 32 logo fixture.
    final codec = await ui.instantiateImageCodec(
      base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAYAAABzenr0AAAAMklEQVR4nO3OwQkAMAgAMWfojG7h8HYKpYUc3D8R0oudrJ4YAAAAAAAAAAAA4B+AtNkFsS2p7t+dx1IAAAAASUVORK5CYII=',
      ),
    );
    try {
      final frame = await codec.getNextFrame();
      return SourceLogoFixture._(frame.image);
    } finally {
      codec.dispose();
    }
  }

  @override
  Future<SourceLogoFixture> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    SourceLogoFixture key,
    ImageDecoderCallback decode,
  ) => OneFrameImageStreamCompleter(
    SynchronousFuture(ImageInfo(image: key._image.clone())),
  );

  void dispose() => _image.dispose();
}
