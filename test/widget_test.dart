import 'package:flutter_test/flutter_test.dart';
import 'package:mkarya/main.dart';

void main() {
  testWidgets('MKaryaApp smoke test - memverifikasi navigasi utama', (WidgetTester tester) async {
    // Render aplikasi utama
    await tester.pumpWidget(const MKaryaApp());
    await tester.pumpAndSettle();

    // Verifikasi keberadaan navigasi utama
    expect(find.text('Katalog'), findsOneWidget);
    expect(find.text('Booking'), findsOneWidget);
    expect(find.text('Laporan'), findsWidgets);
    expect(find.text('Input Jasa'), findsWidgets);
  });
}
