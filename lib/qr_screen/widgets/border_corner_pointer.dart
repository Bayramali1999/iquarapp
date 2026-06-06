import 'package:flutter/material.dart';

class BorderCornersPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double cornerLength; // Burchak chizig'ining uzunligi

  BorderCornersPainter({
    required this.color,
    required this.strokeWidth,
    required this.cornerLength,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round; // Burchak uchlarini yumaloq qilish

    final w = size.width;
    final h = size.height;
    final len = cornerLength;

    // 1. Yuqori chap burchak
    canvas.drawLine(Offset(0, 0), Offset(len, 0), paint);
    canvas.drawLine(Offset(0, 0), Offset(0, len), paint);

    // 2. Yuqori o'ng burchak
    canvas.drawLine(Offset(w, 0), Offset(w - len, 0), paint);
    canvas.drawLine(Offset(w, 0), Offset(w, len), paint);

    // 3. Pastki chap burchak
    canvas.drawLine(Offset(0, h), Offset(len, h), paint);
    canvas.drawLine(Offset(0, h), Offset(0, h - len), paint);

    // 4. Pastki o'ng burchak
    canvas.drawLine(Offset(w, h), Offset(w - len, h), paint);
    canvas.drawLine(Offset(w, h), Offset(w, h - len), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}