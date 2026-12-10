import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/data/services/file_editor_limits.dart';
import 'package:stork/features/dronecan_devices/presentation/utils/bounded_text_replacement.dart';

void main() {
  test('large expansion stops at the file limit', () {
    expect(
      () => boundedTextReplacement(
        'a' * 32768,
        'a',
        'b' * 32768,
        bom: false,
        crlf: false,
      ),
      throwsA(isA<FileEditorLimitException>()),
    );
  });

  test(
    'byte accounting matches UTF-8 encoding, BOM and CRLF normalization',
    () {
      for (final bom in [false, true]) {
        for (final crlf in [false, true]) {
          for (final sample in [
            ('aaa', 'a', 'ž'),
            ('aa', 'a', '\n'),
            ('aa', 'a', '\r\n'),
            ('\ra', 'a', '\n'),
            ('a\n', 'a', '\r'),
            ('a\uDE00', 'a', '\uD83D'),
            ('\uD83Da', 'a', '\uDE00'),
            ('a', 'a', '😀'),
            ('aaa', 'a', ''),
            ('abc', 'x', 'unused'),
          ]) {
            final expected = sample.$1.replaceAll(sample.$2, sample.$3);
            final content = crlf
                ? expected.replaceAll('\r\n', '\n').replaceAll('\n', '\r\n')
                : expected;
            final size = utf8.encode('${bom ? '\uFEFF' : ''}$content').length;
            expect(
              boundedTextReplacement(
                sample.$1,
                sample.$2,
                sample.$3,
                bom: bom,
                crlf: crlf,
                maxBytes: size,
              ),
              expected,
            );
            if (size > 0) {
              expect(
                () => boundedTextReplacement(
                  sample.$1,
                  sample.$2,
                  sample.$3,
                  bom: bom,
                  crlf: crlf,
                  maxBytes: size - 1,
                ),
                throwsA(isA<FileEditorLimitException>()),
              );
            }
          }
        }
      }
    },
  );
}
