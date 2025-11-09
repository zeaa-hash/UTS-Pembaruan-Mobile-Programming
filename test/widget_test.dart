import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts/main.dart'; // pastikan nama project kamu benar

void main() {
  testWidgets('Menampilkan halaman login dan navigasi ke dashboard', (
    WidgetTester tester,
  ) async {
    // Jalankan aplikasi utama
    await tester.pumpWidget(const FoodieApp());

    // Pastikan teks utama di halaman login muncul
    expect(find.text('Selamat Datang di Foodie Market!'), findsOneWidget);
    expect(
      find.text('Nikmati berbagai pilihan makanan lezat setiap hari.'),
      findsOneWidget,
    );

    // Pastikan ada dua textfield untuk email dan password
    expect(find.byType(TextField), findsNWidgets(2));

    // Pastikan tombol login muncul
    expect(find.text('Login'), findsOneWidget);

    // Tekan tombol login
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle(); // Tunggu sampai halaman berpindah

    // Verifikasi halaman Dashboard tampil
    expect(find.textContaining('Halo'), findsOneWidget);

    // Pastikan kategori muncul
    expect(find.text('Kategori'), findsOneWidget);
    expect(find.text('Pizza'), findsOneWidget);
    expect(find.text('Burger'), findsOneWidget);

    // Pastikan rekomendasi makanan tampil
    expect(find.textContaining('Rekomendasi'), findsOneWidget);
    expect(find.byType(Card), findsWidgets);
  });
}
