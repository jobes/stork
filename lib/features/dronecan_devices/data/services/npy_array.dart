import 'dart:convert';
import 'dart:typed_data';

import 'npy_header.dart';
import 'file_editor_limits.dart';

enum NpyValueError {
  boolean,
  floatingPoint,
  float32Overflow,
  integer,
  integerRange,
  record,
}

/// Stable validation codes; presentation maps these to localized explanations.
class NpyValueException extends FormatException {
  const NpyValueException(this.kind, super.message, {this.min, this.max});
  final NpyValueError kind;
  final String? min;
  final String? max;
}

/// Numeric NPY arrays; header and untouched values remain byte-for-byte intact.
/// No Python evaluation, pickle loading, shape or dtype conversion.
class NpyArray {
  NpyArray._(
    this.bytes,
    this.dataOffset,
    this.dtype,
    this.kind,
    this.itemSize,
    this.endian,
    this.shape,
    this.fortranOrder, [
    this.fields = const [],
    this.descriptor,
  ]);

  final List<NpyField> fields;
  final Object? descriptor;
  bool get isStructured => fields.isNotEmpty;
  String get descriptorLiteral => npyLiteral(descriptor ?? dtype);

  static NpyArray _scalar(String dtype) {
    final match = RegExp(r'^([<>=|])([biuf])([1248])$').firstMatch(dtype);
    if (match == null) {
      throw const FormatException('Unsupported NPY column type.');
    }
    final kind = match[2]!;
    final width = int.parse(match[3]!);
    if ((kind == 'b' && width != 1) ||
        (kind == 'f' && width != 4 && width != 8) ||
        (match[1] == '|' && width != 1)) {
      throw const FormatException('Unsupported NPY column type.');
    }
    return NpyArray._(
      Uint8List(0),
      0,
      dtype,
      kind,
      width,
      match[1] == '>'
          ? Endian.big
          : match[1] == '='
          ? Endian.host
          : Endian.little,
      const [],
      false,
    );
  }

  /// Empty record array: each field is a separately typed table column.
  factory NpyArray.createTable(
    List<NpyColumn> columns, {
    int maxBytes = maxFileEditorBytes,
  }) {
    if (columns.isEmpty || columns.length > 256) {
      throw const FormatException('Invalid number of columns.');
    }
    final names = <String>{};
    final descr = <List<String>>[];
    for (final column in columns) {
      if (column.name.isEmpty ||
          column.name.contains('\u0000') ||
          !names.add(column.name)) {
        throw const FormatException(
          'Column names must be non-empty and unique.',
        );
      }
      final type = creationTypes[column.type];
      if (type == null) {
        throw const FormatException('Unsupported NPY column type.');
      }
      descr.add([column.name, type]);
    }
    final description =
        "{'descr': ${npyLiteral(descr)}, 'fortran_order': False, 'shape': (0,), }";
    final padding = (64 - (10 + description.length + 1) % 64) % 64;
    final header = ascii.encode('$description${' ' * padding}\n');
    if (header.length > 65535 || 10 + header.length > maxBytes) {
      throw RangeError('NPY file exceeds size limit.');
    }
    final bytes = Uint8List(10 + header.length)
      ..setAll(0, [0x93, ...ascii.encode('NUMPY'), 1, 0]);
    ByteData.sublistView(bytes).setUint16(8, header.length, Endian.little);
    bytes.setAll(10, header);
    return NpyArray.parse(bytes);
  }

  final Uint8List bytes;
  final int dataOffset;
  final String dtype;
  final String kind;
  final int itemSize;
  final Endian endian;
  final List<int> shape;
  final bool fortranOrder;

  /// Types supported by both creation and the table editor. Multibyte values
  /// are written little-endian for a portable, predictable new-file format.
  static const creationTypes = <String, String>{
    'float32': '<f4',
    'float64': '<f8',
    'int8': '|i1',
    'uint8': '|u1',
    'int16': '<i2',
    'uint16': '<u2',
    'int32': '<i4',
    'uint32': '<u4',
    'int64': '<i8',
    'uint64': '<u8',
    'bool': '|b1',
  };

  static List<int> parseShape(String text) {
    final value = text.trim();
    if (value == '()') return const [];
    final parts = value.split(RegExp(r'[,x×]'));
    if (parts.length > 64 ||
        parts.any((s) => !RegExp(r'^\s*\d+\s*$').hasMatch(s))) {
      throw const FormatException('Invalid array dimensions.');
    }
    return parts.map((part) {
      final dimension = int.tryParse(part.trim());
      if (dimension == null || dimension > 0x7FFFFFFF) {
        throw const FormatException('Invalid array dimensions.');
      }
      return dimension;
    }).toList();
  }

  /// A complete NPY 1.0 file, including its aligned header and initial values.
  /// Validate size and the fill value before allocating the data buffer.
  factory NpyArray.create({
    required String type,
    required List<int> shape,
    String initialValue = '0',
    int maxBytes = maxFileEditorBytes,
  }) {
    final dtype = creationTypes[type];
    if (dtype == null) throw const FormatException('Unsupported NPY dtype.');
    if (shape.length > 64 || shape.any((n) => n < 0 || n > 0x7FFFFFFF)) {
      throw const FormatException('Invalid array dimensions.');
    }
    final kind = dtype[1];
    final width = int.parse(dtype.substring(2));
    final dimensions = shape.isEmpty
        ? ''
        : '${shape.join(', ')}${shape.length == 1 ? ',' : ''}';
    final description =
        "{'descr': '$dtype', 'fortran_order': False, 'shape': ($dimensions), }";
    final padding = (64 - (10 + description.length + 1) % 64) % 64;
    final header = ascii.encode('$description${' ' * padding}\n');
    final dataOffset = 10 + header.length;
    if (maxBytes < dataOffset) throw RangeError('NPY file exceeds size limit.');
    final capacity = (maxBytes - dataOffset) ~/ width;
    var count = shape.contains(0) ? 0 : 1;
    if (count != 0) {
      for (final dimension in shape) {
        if (count > capacity ~/ dimension) {
          throw RangeError('NPY file exceeds size limit.');
        }
        count *= dimension;
      }
    }
    if (count > capacity) throw RangeError('NPY file exceeds size limit.');
    final metadata = NpyArray._(
      Uint8List(0),
      dataOffset,
      dtype,
      kind,
      width,
      Endian.little,
      List.unmodifiable(shape),
      false,
    );
    final fill = metadata.encodeValue(initialValue);
    final bytes = Uint8List(dataOffset + count * width);
    bytes.setAll(0, [0x93, ...ascii.encode('NUMPY'), 1, 0]);
    ByteData.sublistView(bytes).setUint16(8, header.length, Endian.little);
    bytes.setAll(10, header);
    if (fill.any((byte) => byte != 0)) {
      for (var offset = dataOffset; offset < bytes.length; offset += width) {
        bytes.setRange(offset, offset + width, fill);
      }
    }
    return NpyArray._(
      bytes,
      dataOffset,
      dtype,
      kind,
      width,
      Endian.little,
      List.unmodifiable(shape),
      false,
    );
  }

  factory NpyArray.parse(Uint8List bytes) {
    if (bytes.length < 10 ||
        bytes[0] != 0x93 ||
        ascii.decode(bytes.sublist(1, 6), allowInvalid: true) != 'NUMPY') {
      throw const FormatException('Not an NPY file.');
    }
    final version = bytes[6];
    if (version < 1 || version > 3 || bytes[7] != 0) {
      throw const FormatException('Unsupported NPY version.');
    }
    final prefix = version == 1 ? 10 : 12;
    if (bytes.length < prefix) {
      throw const FormatException('Truncated NPY header.');
    }
    final view = ByteData.sublistView(bytes);
    final headerSize = version == 1
        ? view.getUint16(8, Endian.little)
        : view.getUint32(8, Endian.little);
    if (headerSize > bytes.length - prefix) {
      throw const FormatException('Truncated NPY header.');
    }
    final header = (version == 3 ? utf8 : latin1).decode(
      bytes.sublist(prefix, prefix + headerSize),
    );
    final parsed = parseNpyHeader(header);
    if (parsed is! Map<String, Object?> ||
        parsed.length != 3 ||
        parsed['fortran_order'] is! bool ||
        parsed['shape'] is! List) {
      throw const FormatException('Invalid NPY header.');
    }
    final descr = parsed['descr'];
    final fields = <NpyField>[];
    var dtype = '';
    var kind = '';
    var width = 0;
    var endian = Endian.little;
    if (descr is String) {
      final scalar = _scalar(descr);
      dtype = descr;
      kind = scalar.kind;
      width = scalar.itemSize;
      endian = scalar.endian;
    } else if (descr is List && descr.isNotEmpty && descr.length <= 1024) {
      final names = <String>{};
      for (final field in descr) {
        if (field is! List ||
            field.length != 2 ||
            field[0] is! String ||
            field[1] is! String) {
          throw const FormatException(
            'Only scalar numeric NPY columns are supported.',
          );
        }
        final name = field[0] as String;
        final type = field[1] as String;
        if (name.isEmpty) {
          final padding = RegExp(r'^[|<>]V([0-9]+)$').firstMatch(type);
          final size = padding == null ? null : int.tryParse(padding[1]!);
          if (size == null || size < 1 || size > 16 * 1024 * 1024) {
            throw const FormatException('Unsupported NPY padding.');
          }
          width += size;
        } else {
          if (name.contains('\u0000') || !names.add(name)) {
            throw const FormatException('Invalid NPY column name.');
          }
          final scalar = _scalar(type);
          fields.add(NpyField(name, width, scalar));
          width += scalar.itemSize;
        }
        if (width > 16 * 1024 * 1024) {
          throw const FormatException('NPY record is too large.');
        }
      }
      if (fields.isEmpty) {
        throw const FormatException('No supported NPY columns.');
      }
      dtype = 'record';
      kind = 'record';
    } else {
      throw const FormatException('Unsupported NPY dtype.');
    }
    final rawShape = parsed['shape'] as List;
    if (rawShape.length > 64 ||
        rawShape.any((n) => n is! int || n < 0 || n > 0x7FFFFFFF)) {
      throw const FormatException('Invalid NPY dimensions.');
    }
    if (fields.isNotEmpty && rawShape.length != 1) {
      throw const FormatException(
        'Structured NPY tables must be one-dimensional record arrays.',
      );
    }
    final shape = rawShape.cast<int>();
    final offset = prefix + headerSize;
    final capacity = (bytes.length - offset) ~/ width;
    var count = shape.contains(0) ? 0 : 1;
    if (count != 0) {
      for (final dim in shape) {
        if (count > capacity ~/ dim) {
          throw const FormatException('Truncated NPY data.');
        }
        count *= dim;
      }
    }
    if (bytes.length - offset != count * width) {
      throw const FormatException('NPY data length does not match shape.');
    }
    return NpyArray._(
      bytes,
      offset,
      dtype,
      kind,
      width,
      endian,
      List.unmodifiable(shape),
      parsed['fortran_order'] as bool,
      List.unmodifiable(fields),
      descr,
    );
  }

  /// Append a zero-filled slice along an axis, preserving every existing byte
  /// value, dtype, endian, layout and NPY version (including NaN bit patterns).
  NpyArray appendAlongAxis(int axis, {int maxBytes = maxFileEditorBytes}) {
    RangeError.checkValidIndex(axis, shape);
    return _resizeAxis(axis, shape[axis], insert: true, maxBytes: maxBytes);
  }

  NpyArray removeAlongAxis(
    int axis,
    int index, {
    int maxBytes = maxFileEditorBytes,
  }) {
    RangeError.checkValidIndex(axis, shape);
    RangeError.checkValueInInterval(index, 0, shape[axis] - 1);
    return _resizeAxis(axis, index, insert: false, maxBytes: maxBytes);
  }

  NpyArray _resizeAxis(
    int axis,
    int index, {
    required bool insert,
    required int maxBytes,
  }) {
    final nextShape = List<int>.of(shape);
    if (insert && nextShape[axis] == 0x7FFFFFFF) {
      throw RangeError('NPY dimension is too large.');
    }
    nextShape[axis] += insert ? 1 : -1;
    final dimensions =
        '${nextShape.join(', ')}${nextShape.length == 1 ? ',' : ''}';
    final description =
        "{'descr': $descriptorLiteral, 'fortran_order': ${fortranOrder ? 'True' : 'False'}, 'shape': ($dimensions), }";
    final version = bytes[6];
    final prefix = version == 1 ? 10 : 12;
    final padding = (64 - (prefix + description.length + 1) % 64) % 64;
    final header = (version == 3 ? utf8 : latin1).encode(
      '$description${' ' * padding}\n',
    );
    if (version == 1 && header.length > 65535) {
      throw RangeError('NPY header is too large.');
    }
    final offset = prefix + header.length;
    if (maxBytes < offset) throw RangeError('NPY file exceeds size limit.');
    final capacity = (maxBytes - offset) ~/ itemSize;
    var count = nextShape.contains(0) ? 0 : 1;
    if (count != 0) {
      for (final dimension in nextShape) {
        if (count > capacity ~/ dimension) {
          throw RangeError('NPY file exceeds size limit.');
        }
        count *= dimension;
      }
    }
    final next = Uint8List(offset + count * itemSize);
    next.setAll(0, [0x93, ...ascii.encode('NUMPY'), version, 0]);
    final view = ByteData.sublistView(next);
    if (version == 1) {
      view.setUint16(8, header.length, Endian.little);
    } else {
      view.setUint32(8, header.length, Endian.little);
    }
    next.setAll(prefix, header);
    if (bytes.length > dataOffset && count > 0) {
      var inner = 1;
      final innerAxes = fortranOrder ? shape.take(axis) : shape.skip(axis + 1);
      for (final dimension in innerAxes) {
        inner *= dimension;
      }
      final oldBlock = shape[axis] * inner * itemSize;
      final newBlock = nextShape[axis] * inner * itemSize;
      for (
        var source = dataOffset, destination = offset;
        source < bytes.length;
        source += oldBlock, destination += newBlock
      ) {
        final before = index * inner * itemSize;
        final skipped = insert ? 0 : inner * itemSize;
        final gap = insert ? inner * itemSize : 0;
        next.setRange(destination, destination + before, bytes, source);
        final remaining = oldBlock - before - skipped;
        next.setRange(
          destination + before + gap,
          destination + before + gap + remaining,
          bytes,
          source + before + skipped,
        );
      }
    }
    return NpyArray.parse(next);
  }

  NpyArray cellType(List<int> indices) {
    if (!isStructured) return this;
    if (indices.length != 2) throw ArgumentError('Expected row and column.');
    RangeError.checkValidIndex(indices[1], fields);
    return fields[indices[1]].scalar;
  }

  Uint8List encodeCell(List<int> indices, String value) =>
      cellType(indices).encodeValue(value);

  int offsetOf(List<int> indices) {
    if (isStructured) {
      cellType(indices);
      RangeError.checkValueInInterval(indices[0], 0, shape.single - 1);
      return dataOffset + indices[0] * itemSize + fields[indices[1]].offset;
    }
    if (indices.length != shape.length) {
      throw ArgumentError('Invalid array index');
    }
    var index = 0;
    var stride = 1;
    for (var n = 0; n < shape.length; n++) {
      final axis = fortranOrder ? n : shape.length - 1 - n;
      RangeError.checkValueInInterval(
        indices[axis],
        0,
        shape[axis] - 1,
        'index',
      );
      index += indices[axis] * stride;
      stride *= shape[axis];
    }
    return dataOffset + index * itemSize;
  }

  String valueAt(List<int> indices) {
    final offset = offsetOf(indices);
    return cellType(indices)._readValue(bytes, offset);
  }

  String _readValue(Uint8List bytes, int offset) {
    if (kind == 'b') return bytes[offset] == 0 ? 'false' : 'true';
    if (kind == 'f') {
      final view = ByteData.sublistView(bytes);
      return (itemSize == 4
              ? view.getFloat32(offset, endian)
              : view.getFloat64(offset, endian))
          .toString();
    }
    var value = BigInt.zero;
    for (var i = 0; i < itemSize; i++) {
      final position = endian == Endian.little ? itemSize - 1 - i : i;
      value = (value << 8) | BigInt.from(bytes[offset + position]);
    }
    if (kind == 'i' &&
        (value & (BigInt.one << (itemSize * 8 - 1))) != BigInt.zero) {
      value -= BigInt.one << (itemSize * 8);
    }
    return value.toString();
  }

  Uint8List encodeValue(String text) {
    if (isStructured) {
      throw const NpyValueException(
        NpyValueError.record,
        'Choose a column to encode a record value.',
      );
    }
    final value = text.trim();
    final out = Uint8List(itemSize);
    if (kind == 'b') {
      if (!['true', 'false', '0', '1'].contains(value.toLowerCase())) {
        throw const NpyValueException(
          NpyValueError.boolean,
          'Expected true, false, 0 or 1.',
        );
      }
      out[0] = ['true', '1'].contains(value.toLowerCase()) ? 1 : 0;
    } else if (kind == 'f') {
      final number = double.tryParse(value);
      if (number == null) {
        throw const NpyValueException(
          NpyValueError.floatingPoint,
          'Invalid floating point value.',
        );
      }
      final view = ByteData.sublistView(out);
      if (itemSize == 4) {
        view.setFloat32(0, number, endian);
        if (number.isFinite && !view.getFloat32(0, endian).isFinite) {
          throw const NpyValueException(
            NpyValueError.float32Overflow,
            'Value exceeds float32 range.',
          );
        }
      } else {
        view.setFloat64(0, number, endian);
      }
    } else {
      var number = BigInt.tryParse(value);
      if (number == null) {
        throw const NpyValueException(
          NpyValueError.integer,
          'Expected an integer.',
        );
      }
      final bits = itemSize * 8;
      final min = kind == 'i' ? -(BigInt.one << (bits - 1)) : BigInt.zero;
      final max = (BigInt.one << (kind == 'i' ? bits - 1 : bits)) - BigInt.one;
      if (number < min || number > max) {
        throw NpyValueException(
          NpyValueError.integerRange,
          'Value must be between $min and $max.',
          min: min.toString(),
          max: max.toString(),
        );
      }
      if (number.isNegative) number += BigInt.one << bits;
      for (var i = 0; i < itemSize; i++) {
        out[endian == Endian.little ? i : itemSize - 1 - i] =
            ((number >> (8 * i)) & BigInt.from(255)).toInt();
      }
    }
    return out;
  }
}

class NpyColumn {
  const NpyColumn(this.name, this.type);
  final String name;
  final String type;
}

class NpyField {
  const NpyField(this.name, this.offset, this.scalar);
  final String name;
  final int offset;
  final NpyArray scalar;
  String get typeName => NpyArray.creationTypes.entries
      .where((entry) => entry.value.substring(1) == scalar.dtype.substring(1))
      .map((entry) => entry.key)
      .first;
}
