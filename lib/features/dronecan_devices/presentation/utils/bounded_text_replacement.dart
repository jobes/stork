import '../../data/services/file_editor_limits.dart';

/// Literal replacement bounded by its saved UTF-8 size, including BOM and CRLF.
/// Counts across chunk boundaries, including split UTF-16 surrogate pairs.
String boundedTextReplacement(
  String source,
  String find,
  String replacement, {
  required bool bom,
  required bool crlf,
  int maxBytes = maxFileEditorBytes,
}) {
  if (find.isEmpty) return source;
  final output = StringBuffer();
  var bytes = bom ? 3 : 0;
  if (bytes > maxBytes) throw const FileEditorLimitException();
  var previous = -1;
  void append(String chunk) {
    for (final unit in chunk.codeUnits) {
      if (crlf && unit == 10) {
        bytes += previous == 13 ? 1 : 2;
      } else if (unit < 0x80) {
        bytes++;
      } else if (unit < 0x800) {
        bytes += 2;
      } else if (unit >= 0xDC00 &&
          unit <= 0xDFFF &&
          previous >= 0xD800 &&
          previous <= 0xDBFF) {
        bytes++; // The high surrogate already contributed three bytes.
      } else {
        bytes += 3;
      }
      if (bytes > maxBytes) throw const FileEditorLimitException();
      previous = unit;
    }
    output.write(chunk);
  }

  var start = 0;
  while (true) {
    final at = source.indexOf(find, start);
    if (at < 0) {
      append(source.substring(start));
      return output.toString();
    }
    append(source.substring(start, at));
    append(replacement);
    start = at + find.length;
  }
}
