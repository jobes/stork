/// Numeric NPY values are ASCII, so character counts equal UTF-8 byte counts.
const worksheetClipboardBytes = 64 * 1024;

/// Returns null as soon as the output budget would be exceeded. No row strings
/// are materialized, and the buffer never grows beyond [maxBytes].
String? worksheetText(
  int rows,
  int columns,
  String Function(int row, int column) valueAt, {
  int? maxBytes = worksheetClipboardBytes,
  String columnSeparator = '\t',
}) {
  final output = StringBuffer();
  for (var r = 0; r < rows; r++) {
    for (var c = 0; c < columns; c++) {
      final separator = c > 0
          ? columnSeparator
          : r > 0
          ? '\n'
          : '';
      final value = valueAt(r, c);
      if (maxBytes != null &&
          output.length + separator.length + value.length > maxBytes) {
        return null;
      }
      output.write(separator);
      output.write(value);
    }
  }
  return output.toString();
}
