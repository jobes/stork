/// The small Python-literal subset used by NPY headers. Never evaluates code.
Object? parseNpyHeader(String source) => _Parser(source).parse();

String npyLiteral(Object? value) {
  if (value is String) {
    final result = StringBuffer("'");
    for (final rune in value.runes) {
      if (rune == 39 || rune == 92) {
        result.write('\\');
        result.writeCharCode(rune);
      } else if (rune < 32 || rune >= 127) {
        final prefix = rune <= 0xffff ? 'u' : 'U';
        final width = rune <= 0xffff ? 4 : 8;
        result.write('\\$prefix${rune.toRadixString(16).padLeft(width, '0')}');
      } else {
        result.writeCharCode(rune);
      }
    }
    return "$result'";
  }
  if (value is List) {
    return '[${value.map((field) {
      if (field is! List) throw const FormatException('Invalid NPY descriptor.');
      return '(${field.map(npyLiteral).join(', ')})';
    }).join(', ')}]';
  }
  throw const FormatException('Unsupported NPY descriptor.');
}

class _Parser {
  _Parser(this.source);
  final String source;
  int position = 0;
  int items = 0;
  Never _invalid() =>
      throw const FormatException('Invalid or unsupported NPY header.');
  void _space() {
    while (position < source.length && ' \n\r\t'.contains(source[position])) {
      position++;
    }
  }

  Object? parse() {
    if (source.length > 256 * 1024) _invalid();
    final result = _value(0);
    _space();
    if (position != source.length) _invalid();
    return result;
  }

  Object? _value(int depth) {
    if (depth > 8 || ++items > 10000) _invalid();
    _space();
    if (position >= source.length) _invalid();
    final ch = source[position++];
    if (ch == '"' || ch == "'") return _string(ch);
    if (ch == '[' || ch == '(') {
      final end = ch == '[' ? ']' : ')';
      final values = <Object?>[];
      _space();
      while (position < source.length && source[position] != end) {
        values.add(_value(depth + 1));
        _space();
        if (position < source.length && source[position] == end) break;
        if (position >= source.length || source[position++] != ',') _invalid();
        _space();
      }
      if (position >= source.length || source[position++] != end) _invalid();
      return values;
    }
    if (ch == '{') {
      final values = <String, Object?>{};
      _space();
      while (position < source.length && source[position] != '}') {
        final key = _value(depth + 1);
        if (key is! String || values.containsKey(key)) _invalid();
        _space();
        if (position >= source.length || source[position++] != ':') _invalid();
        values[key] = _value(depth + 1);
        _space();
        if (position < source.length && source[position] == '}') break;
        if (position >= source.length || source[position++] != ',') _invalid();
        _space();
      }
      if (position >= source.length || source[position++] != '}') _invalid();
      return values;
    }
    position--;
    for (final (token, value) in [('True', true), ('False', false)]) {
      if (source.startsWith(token, position)) {
        position += token.length;
        return value;
      }
    }
    final start = position;
    while (position < source.length &&
        RegExp(r'[0-9]').hasMatch(source[position])) {
      position++;
    }
    if (start == position) _invalid();
    return int.tryParse(source.substring(start, position)) ?? _invalid();
  }

  String _string(String quote) {
    final result = StringBuffer();
    while (position < source.length) {
      var ch = source[position++];
      if (ch == quote) return result.toString();
      if (ch == '\\') {
        if (position >= source.length) _invalid();
        ch = source[position++];
        if (ch == 'u' || ch == 'x' || ch == 'U') {
          final count = ch == 'x'
              ? 2
              : ch == 'u'
              ? 4
              : 8;
          if (position + count > source.length) _invalid();
          final code = int.tryParse(
            source.substring(position, position + count),
            radix: 16,
          );
          if (code == null || code > 0x10ffff) _invalid();
          result.writeCharCode(code);
          position += count;
          continue;
        }
        ch = switch (ch) {
          'n' => '\n',
          'r' => '\r',
          't' => '\t',
          '\\' => '\\',
          "'" => "'",
          '"' => '"',
          _ => _invalid(),
        };
      }
      result.write(ch);
    }
    return _invalid();
  }
}
