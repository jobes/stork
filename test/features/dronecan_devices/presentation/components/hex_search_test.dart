import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/presentation/components/file_editors/hex_file_editor.dart';

void main() {
  test(
    'searches after selection, then wraps, including overlapping matches',
    () {
      final data = Uint8List.fromList([1, 1, 1, 1, 0, 1, 1]);
      final needle = Uint8List.fromList([1, 1]);
      expect(findHexBytes(data, needle, 0), 1);
      expect(findHexBytes(data, needle, 1), 2);
      expect(findHexBytes(data, needle, 2), 5);
      expect(findHexBytes(data, needle, 5), 0);
      expect(findHexBytes(data, needle, 6), 0);
      expect(findHexBytes(data, needle, data.length), 1);
    },
  );

  test('matches may end at EOF but never cross it', () {
    final data = Uint8List.fromList([1, 2, 3]);
    expect(findHexBytes(data, Uint8List.fromList([2, 3]), 0), 1);
    expect(findHexBytes(data, Uint8List.fromList([3, 1]), 0), isNull);
    expect(findHexBytes(data, data, 0), 0);
    expect(findHexBytes(data, Uint8List(4), 0), isNull);
    expect(findHexBytes(Uint8List(0), Uint8List.fromList([1]), 0), isNull);
    expect(findHexBytes(data, Uint8List(0), 0), isNull);
  });

  test('repeated prefixes in a 32 KiB file handle long near matches', () {
    final data = Uint8List.fromList(List.filled(32 * 1024, 1));
    final needle = Uint8List.fromList(List.filled(16 * 1024, 1))..last = 2;
    expect(findHexBytes(data, needle, 0), isNull);
    data.last = 2;
    expect(findHexBytes(data, needle, 0), 16 * 1024);
  });

  test('agrees with exhaustive matching for short binary inputs', () {
    Uint8List binary(int bits, int length) =>
        Uint8List.fromList(List.generate(length, (i) => (bits >> i) & 1));
    for (var length = 0; length <= 6; length++) {
      for (var bits = 0; bits < (1 << length); bits++) {
        final data = binary(bits, length);
        for (var size = 1; size <= 4; size++) {
          for (var pattern = 0; pattern < (1 << size); pattern++) {
            final needle = binary(pattern, size);
            for (var selected = 0; selected <= length; selected++) {
              int? expected;
              for (var n = 0; n < length; n++) {
                final at = (selected + 1 + n) % length;
                if (at + size <= length &&
                    List.generate(size, (i) => data[at + i])
                        .asMap()
                        .entries
                        .every((entry) => entry.value == needle[entry.key])) {
                  expected = at;
                  break;
                }
              }
              expect(findHexBytes(data, needle, selected), expected);
            }
          }
        }
      }
    }
  });
}
