import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/presentation/utils/worksheet_text.dart';

void main() {
  test('counts separators and permits output exactly at the budget', () {
    String valueAt(int r, int c) => '${r + 1}${c + 1}';
    expect(worksheetText(2, 2, valueAt, maxBytes: 11), '11\t12\n21\t22');
    expect(worksheetText(2, 2, valueAt, maxBytes: 10), isNull);
  });

  test('stops decoding cells when the clipboard budget is exceeded', () {
    var visited = 0;
    expect(
      worksheetText(10000, 10000, (_, _) {
        visited++;
        return 'false';
      }),
      isNull,
    );
    expect(visited, lessThan(worksheetClipboardBytes ~/ 5));
  });

  test('CSV export includes the entire slice without a clipboard budget', () {
    final text = worksheetText(
      12000,
      1,
      (_, _) => 'false',
      maxBytes: null,
      columnSeparator: ',',
    )!;
    expect(
      worksheetText(
        2,
        2,
        (r, c) => '$r$c',
        maxBytes: null,
        columnSeparator: ',',
      ),
      '00,01\n10,11',
    );
    expect(text.length, 71999);
    expect(text.split('\n'), List.filled(12000, 'false'));
    expect(worksheetText(0, 3, (_, _) => fail('empty slice')), '');
  });
}
