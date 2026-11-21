import 'package:flutter_test/flutter_test.dart';
import 'package:mkarya/main.dart';

void main() {
  testWidgets('MKaryaApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MKaryaApp());
    await tester.pumpAndSettle();

    // Verifikasi keberadaan komponen navigasi utama
    expect(find.text('Katalog'), findsOneWidget);
    expect(find.text('Booking'), findsOneWidget);
    expect(find.text('Riwayat'), findsOneWidget);
    expect(find.text('Ke Freelancer'), findsOneWidget);
  });
}
