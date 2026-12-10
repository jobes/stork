import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/data/services/npy_array.dart';
import 'package:stork/features/dronecan_devices/data/services/remote_file_client.dart';

Uint8List fixture(String name) =>
    File('test/features/dronecan_devices/data/services/fixtures/$name.npy')
        .readAsBytesSync();

void main() {
  test('reads actual NumPy 1.0, 2.0 and 3.0 files', () {
    for (final name in ['c_float32', 'v2', 'v3']) {
      final a = NpyArray.parse(fixture(name));
      expect(a.shape, [2, 3]);
      expect(a.dtype, '<f4');
      expect(a.valueAt([1, 2]), '6.0');
      expect(a.offsetOf([1, 0]), a.dataOffset + 12);
    }
  });
  test(
    'Fortran and big endian indexing preserve header and all other cells',
    () {
      final original = fixture('fortran_float64_be');
      final edited = Uint8List.fromList(original);
      final a = NpyArray.parse(edited);
      expect(a.fortranOrder, isTrue);
      expect(a.offsetOf([0, 1]), a.dataOffset + 16);
      final offset = a.offsetOf([1, 1]);
      final encoded = a.encodeValue('123.5');
      edited.setRange(offset, offset + 8, encoded);
      final b = NpyArray.parse(edited);
      expect(b.valueAt([1, 1]), '123.5');
      expect(b.valueAt([0, 1]), '2.0');
      expect(
        edited.sublist(0, a.dataOffset),
        original.sublist(0, a.dataOffset),
      );
      final patches = filePatches(original, edited);
      expect(
        patches.fold<int>(0, (n, p) => n + p.bytes.length),
        lessThanOrEqualTo(8),
      );
      expect(
        patches.every(
          (p) => p.offset >= offset && p.offset + p.bytes.length <= offset + 8,
        ),
        isTrue,
      );
    },
  );
  test('integer values round-trip at signed/unsigned 64-bit limits', () {
    for (final name in ['uint64', 'int64']) {
      final a = NpyArray.parse(fixture(name));
      final values = name == 'uint64'
          ? ['0', '9223372036854775808', '18446744073709551615']
          : ['-9223372036854775808', '0', '9223372036854775807'];
      for (var i = 0; i < 3; i++) {
        expect(a.valueAt([i]), values[i]);
        final offset = a.offsetOf([i]);
        expect(a.encodeValue(values[i]), a.bytes.sublist(offset, offset + 8));
      }
      expect(
        () => a.encodeValue(name == 'uint64' ? '-1' : '9223372036854775808'),
        throwsFormatException,
      );
      expect(
        () => a.encodeValue(
          name == 'uint64' ? '18446744073709551616' : '-9223372036854775809',
        ),
        throwsFormatException,
      );
      expect(() => a.encodeValue('1.5'), throwsFormatException);
    }
  });
  test('supports scalar, boolean, empty and multidimensional arrays', () {
    expect(NpyArray.parse(fixture('scalar')).valueAt([]), '42');
    final b = NpyArray.parse(fixture('bool'));
    expect(b.valueAt([0]), 'true');
    expect(b.encodeValue('false'), [0]);
    expect(() => b.encodeValue('2'), throwsFormatException);
    expect(NpyArray.parse(fixture('empty')).shape, [0, 3]);
    final cube = NpyArray.parse(fixture('cube'));
    expect(cube.valueAt([1, 2, 3]), '23');
    expect(() => cube.valueAt([2, 0, 0]), throwsRangeError);
  });
  test('rejects object arrays, corrupt headers, truncated and excess data', () {
    expect(() => NpyArray.parse(fixture('object')), throwsFormatException);
    expect(() => NpyArray.parse(Uint8List(5)), throwsFormatException);
    final original = fixture('c_float32');
    expect(
      () => NpyArray.parse(
        Uint8List.sublistView(original, 0, original.length - 1),
      ),
      throwsFormatException,
    );
    expect(
      () => NpyArray.parse(Uint8List.fromList([...original, 0])),
      throwsFormatException,
    );
    final corrupt = Uint8List.fromList(original)
      ..[8] = 255
      ..[9] = 255;
    expect(() => NpyArray.parse(corrupt), throwsFormatException);
  });
  test(
    'float32 rejects finite overflow and permits explicit infinities/NaN',
    () {
      final a = NpyArray.parse(fixture('c_float32'));
      expect(() => a.encodeValue('1e100'), throwsFormatException);
      expect(a.encodeValue('NaN').length, 4);
      expect(a.encodeValue('Infinity').length, 4);
    },
  );
  test('new NPY bytes match an independent NumPy-generated file', () {
    final created = NpyArray.create(
      type: 'float32',
      shape: [2, 3],
      initialValue: '7.5',
    );
    expect(created.bytes, fixture('created_float32'));
    expect(created.dataOffset % 64, 0);
    expect(created.valueAt([1, 2]), '7.5');
  });
  test('creates all editable types with typed initial values', () {
    for (final type in NpyArray.creationTypes.keys) {
      final value = type == 'bool'
          ? 'true'
          : type.startsWith('uint')
          ? '7'
          : '-7';
      final created = NpyArray.create(
        type: type,
        shape: [2, 2],
        initialValue: value,
      );
      final parsed = NpyArray.parse(created.bytes);
      expect(parsed.dtype, NpyArray.creationTypes[type]);
      expect(parsed.shape, [2, 2]);
      expect(parsed.valueAt([1, 1]), type.startsWith('float') ? '-7.0' : value);
      expect(parsed.fortranOrder, isFalse);
    }
    final largest = NpyArray.create(
      type: 'uint64',
      shape: [1],
      initialValue: '18446744073709551615',
    );
    expect(NpyArray.parse(largest.bytes).valueAt([0]), '18446744073709551615');
  });
  test('creation supports vectors, scalars and empty arrays', () {
    final vector = NpyArray.create(type: 'float32', shape: [4]);
    expect(NpyArray.parse(vector.bytes).valueAt([3]), '0.0');
    expect(
      NpyArray.parse(
        NpyArray.create(type: 'int16', shape: [], initialValue: '42').bytes,
      ).valueAt([]),
      '42',
    );
    expect(
      NpyArray.parse(
        NpyArray.create(type: 'float64', shape: [0, 2147483647]).bytes,
      ).shape,
      [0, 2147483647],
    );
  });
  test('creation validates size and values before allocating array data', () {
    final valid = NpyArray.create(type: 'float32', shape: [4]);
    expect(
      NpyArray.create(
        type: 'float32',
        shape: [4],
        maxBytes: valid.bytes.length,
      ).bytes,
      valid.bytes,
    );
    expect(
      () => NpyArray.create(
        type: 'float32',
        shape: [4],
        maxBytes: valid.bytes.length - 1,
      ),
      throwsRangeError,
    );
    expect(
      () => NpyArray.create(type: 'float32', shape: [2147483647, 2147483647]),
      throwsRangeError,
    );
    expect(
      () => NpyArray.create(type: 'float32', shape: [-1]),
      throwsFormatException,
    );
    expect(
      () => NpyArray.create(type: 'float32', shape: List.filled(65, 1)),
      throwsFormatException,
    );
    expect(
      () => NpyArray.create(type: 'uint8', shape: [1], initialValue: '256'),
      throwsFormatException,
    );
    expect(
      () => NpyArray.create(type: 'bool', shape: [0], initialValue: '2'),
      throwsFormatException,
    );
    expect(
      () => NpyArray.create(type: 'float32', shape: [1], initialValue: '1e100'),
      throwsFormatException,
    );
  });
  test(
    'parses dimension input without accepting negative or partial shapes',
    () {
      expect(NpyArray.parseShape('4'), [4]);
      expect(NpyArray.parseShape('2, 4'), [2, 4]);
      expect(NpyArray.parseShape('2 x 4 × 3'), [2, 4, 3]);
      expect(NpyArray.parseShape('()'), isEmpty);
      expect(NpyArray.parseShape('0, 3'), [0, 3]);
      for (final invalid in ['', '-1', '2,', '2.5', '2,,4', '2147483648']) {
        expect(() => NpyArray.parseShape(invalid), throwsFormatException);
      }
    },
  );
  test('row resizing preserves C/Fortran, endian, and each NPY version', () {
    for (final name in ['c_float32', 'fortran_float64_be', 'v2', 'v3']) {
      final a = NpyArray.parse(fixture(name));
      final appended = a.appendAlongAxis(0);
      expect(appended.shape, [3, 3]);
      expect(appended.dtype, a.dtype);
      expect(appended.fortranOrder, a.fortranOrder);
      expect(appended.bytes[6], a.bytes[6]);
      expect(appended.valueAt([1, 2]), '6.0');
      expect(appended.valueAt([2, 2]), '0.0');
      final removed = appended.removeAlongAxis(0, 0);
      expect(removed.shape, [2, 3]);
      expect(removed.valueAt([0, 0]), '4.0');
      expect(removed.valueAt([1, 0]), '0.0');
      expect(appended.removeAlongAxis(0, 2).bytes, a.bytes);
      final columns = a.appendAlongAxis(1);
      expect(columns.shape, [2, 4]);
      expect(columns.valueAt([1, 2]), '6.0');
      expect(columns.valueAt([1, 3]), '0.0');
      expect(columns.removeAlongAxis(1, 1).valueAt([1, 1]), '6.0');
    }
  });
  test('row resizing handles vectors, cubes, empty arrays and limits', () {
    final vector = NpyArray.create(
      type: 'uint64',
      shape: [1],
      initialValue: '18446744073709551615',
    );
    final empty = vector.removeAlongAxis(0, 0);
    expect(empty.shape, [0]);
    expect(empty.appendAlongAxis(0).valueAt([0]), '0');
    expect(vector.appendAlongAxis(0).valueAt([0]), '18446744073709551615');
    final cube = NpyArray.parse(fixture('cube'));
    final resized = cube.appendAlongAxis(1);
    expect(resized.shape, [2, 4, 4]);
    expect(resized.valueAt([1, 2, 3]), '23');
    expect(resized.valueAt([1, 3, 3]), '0');
    expect(resized.removeAlongAxis(1, 3).bytes, cube.bytes);
    expect(
      () => vector.appendAlongAxis(0, maxBytes: vector.bytes.length),
      throwsRangeError,
    );
    expect(() => empty.removeAlongAxis(0, 0), throwsRangeError);
    expect(() => vector.removeAlongAxis(1, 0), throwsRangeError);
  });
  test(
    'new lookup files match NumPy and contain typed columns but no rows',
    () {
      final table = NpyArray.createTable([
        const NpyColumn('rpm', 'int32'),
        const NpyColumn('correction', 'float32'),
      ]);
      expect(table.bytes, fixture('empty_lookup'));
      expect(table.shape, [0]);
      expect(table.itemSize, 8);
      expect(table.fields.map((f) => f.name), ['rpm', 'correction']);
      expect(table.fields.map((f) => f.typeName), ['int32', 'float32']);
      final row = table.appendAlongAxis(0);
      for (final (column, value) in [(0, '1200'), (1, '1.25')]) {
        final bytes = row.encodeCell([0, column], value);
        final offset = row.offsetOf([0, column]);
        row.bytes.setRange(offset, offset + bytes.length, bytes);
      }
      expect(row.valueAt([0, 0]), '1200');
      expect(row.valueAt([0, 1]), '1.25');
      expect(() => row.encodeCell([0, 0], '1.25'), throwsFormatException);
      expect(row.removeAlongAxis(0, 0).bytes, table.bytes);
    },
  );
  test(
    'reads NumPy mixed and aligned record fields without corrupting neighbors',
    () {
      for (final name in ['records', 'aligned_records']) {
        final table = NpyArray.parse(fixture(name));
        expect(table.isStructured, isTrue);
        expect(table.shape, [2]);
        expect(table.valueAt([0, 2]), 'true');
        expect(table.valueAt([1, 2]), 'false');
        final before = table.valueAt([1, 0]);
        final value = table.encodeCell([1, 1], '9.75');
        final offset = table.offsetOf([1, 1]);
        final edited = Uint8List.fromList(table.bytes)
          ..setRange(offset, offset + value.length, value);
        final parsed = NpyArray.parse(edited);
        expect(parsed.valueAt([1, 1]), '9.75');
        expect(parsed.valueAt([1, 0]), before);
        expect(parsed.valueAt([1, 2]), 'false');
        final differences = filePatches(table.bytes, edited);
        expect(
          differences.every(
            (p) =>
                p.offset >= offset &&
                p.offset + p.bytes.length <= offset + value.length,
          ),
          isTrue,
        );
        final appended = parsed.appendAlongAxis(0);
        expect(appended.shape, [3]);
        expect(appended.valueAt([2, 0]), '0');
        expect(appended.valueAt([2, 2]), 'false');
        final removed = appended.removeAlongAxis(0, 0);
        expect(removed.valueAt([0, 1]), '9.75');
        expect(
          removed.fields.map((f) => f.scalar.dtype),
          parsed.fields.map((f) => f.scalar.dtype),
        );
      }
    },
  );
  test(
    'preserves escaped and Unicode field names on creation and resizing',
    () {
      final imported = NpyArray.parse(fixture('unicode_records'));
      expect(imported.fields[0].name, "otáčky 'test'");
      expect(imported.fields[1].name, 'factor\\x😀');
      final resized = imported.appendAlongAxis(0);
      expect(
        resized.fields.map((f) => f.name),
        imported.fields.map((f) => f.name),
      );
      expect(resized.valueAt([0, 1]), '2.5');
      final created = NpyArray.createTable([
        const NpyColumn("otáčky 'test'", 'int32'),
        const NpyColumn('factor\\x😀', 'float64'),
      ]);
      expect(
        created.fields.map((f) => f.name),
        imported.fields.map((f) => f.name),
      );
      expect(
        () => NpyArray.createTable([
          const NpyColumn('same', 'int32'),
          const NpyColumn('same', 'float32'),
        ]),
        throwsFormatException,
      );
      expect(() => NpyArray.createTable([]), throwsFormatException);
    },
  );
}
