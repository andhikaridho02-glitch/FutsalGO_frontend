import 'package:flutter_test/flutter_test.dart';
import 'package:futsal_go/main.dart';

void main() {
  testWidgets('Beranda menampilkan daftar lapangan', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Daftar Lapangan'), findsOneWidget);
  });
}
