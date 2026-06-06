import 'package:flutter/material.dart';

class ScannerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 1. Skaner maydonining o'lchamlari
    const double boxWidth = 260.0;
    const double boxHeight = 260.0;
    const double borderRadius = 24.0; // Burchaklarning yumaloqligi

    final double left = (size.width - boxWidth) / 2;
    final double top = (size.height - boxHeight) / 2;
    final double right = left + boxWidth;
    final double bottom = top + boxHeight;

    final Rect scanRect = Rect.fromLTWH(left, top, boxWidth, boxHeight);
    final RRect rrect = RRect.fromRectAndRadius(scanRect, const Radius.circular(borderRadius));

    // 2. ORQA FONNI TO'QQAYTIRISH (O'rtasini teshib qoldirish)
    final Path backgroundPath = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final Path cutoutPath = Path()..addRRect(rrect);

    final Path finalPath = Path.combine(
      PathOperation.difference,
      backgroundPath,
      cutoutPath,
    );

    final Paint backgroundPaint = Paint()
      ..color = const Color(0xFF030A10).withValues(alpha: 0.75)
      ..style = PaintingStyle.fill;

    canvas.drawPath(finalPath, backgroundPaint);

    // 3. BURCHAKDAGI OQ CHIZIQLARNI (CORNERS) TO'G'RI CHIZISH
    final Paint cornerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round; // Chiziq uchlarini yumaloq qiladi

    const double cornerLength = 32.0; // Burchak chizig'ining umumiy uzunligi

    // Yoy (arc) radiusi burchak radiusiga mos bo'lishi shart
    const Radius arcRadius = Radius.circular(borderRadius);

    // YUQORI CHAP BURCHAK
    canvas.drawPath(
      Path()
        ..moveTo(left, top + cornerLength)
        ..lineTo(left, top + borderRadius) // To'g'ri chiziq burchakka keladi
        ..arcToPoint(Offset(left + borderRadius, top), radius: arcRadius, clockwise: true), // Burchak bo'ylab qayriladi
      cornerPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(left + borderRadius, top)
        ..lineTo(left + cornerLength, top), // Davomidagi to'g'ri chiziq
      cornerPaint,
    );

    // YUQORI O'NG BURCHAK
    canvas.drawPath(
      Path()
        ..moveTo(right - cornerLength, top)
        ..lineTo(right - borderRadius, top)
        ..arcToPoint(Offset(right, top + borderRadius), radius: arcRadius, clockwise: true),
      cornerPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(right, top + borderRadius)
        ..lineTo(right, top + cornerLength),
      cornerPaint,
    );

    // PASTKI CHAP BURCHAK
    canvas.drawPath(
      Path()
        ..moveTo(left, bottom - cornerLength)
        ..lineTo(left, bottom - borderRadius)
        ..arcToPoint(Offset(left + borderRadius, bottom), radius: arcRadius, clockwise: false), // Teskari yo'nalish
      cornerPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(left + borderRadius, bottom)
        ..lineTo(left + cornerLength, bottom),
      cornerPaint,
    );

    // PASTKI O'NG BURCHAK
    canvas.drawPath(
      Path()
        ..moveTo(right - cornerLength, bottom)
        ..lineTo(right - borderRadius, bottom)
        ..arcToPoint(Offset(right, bottom - borderRadius), radius: arcRadius, clockwise: false),
      cornerPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(right, bottom - borderRadius)
        ..lineTo(right, bottom - cornerLength),
      cornerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}