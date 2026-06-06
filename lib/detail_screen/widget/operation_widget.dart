import 'dart:ui';
import 'package:flutter/material.dart';

class MileageStatsDashboard extends StatelessWidget {
  const MileageStatsDashboard({
    super.key,
    this.totalKm,
    this.afterKm,
    this.middleKm,
  });

  final String? totalKm;
  final String? afterKm;
  final String? middleKm;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 340,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _TimelineCurvePainter())),

          Positioned(
            left: 16,
            top: 20,
            child: _buildStatsCard(
              title: "Общий пробег",
              value: "${totalKm ?? "--"} км",
            ),
          ),
          Positioned(
            right: 16,
            top: 135,
            child: _buildStatsCard(
              title: "Последние 30 дней",
              value: "${afterKm ?? "--"} км",
            ),
          ),
          Positioned(
            left: 16,
            bottom: 20,
            child: _buildStatsCard(
              title: "В среднем за день",
              value: "${middleKm ?? "--"} км",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard({required String title, required String value}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: 164,
          height: 66,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF0D161F).withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.06),
              width: 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white38,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;

    // To'lqin uchrashadigan 3 ta asosiy nuqtaning koordinatalari (X, Y)
    final p1 = Offset(width * 0.52, 60); // Yuqori nuqta
    final p2 = Offset(width * 0.38, 175); // O'rta nuqta
    final p3 = Offset(width * 0.60, 290); // Pastki nuqta

    // 1. S-SIMON EGRI CHIZIQ PATH-NI YARATISH
    final Path path = Path();
    path.moveTo(p1.dx, p1.dy);

    // Birinchi bo'lak egri chiziq
    path.cubicTo(p1.dx + 10, p1.dy + 60, p2.dx + 10, p2.dy - 60, p2.dx, p2.dy);

    // Ikkinchi bo'lak egri chiziq
    path.cubicTo(p2.dx - 10, p2.dy + 60, p3.dx - 10, p3.dy - 60, p3.dx, p3.dy);

    // 2. PATH-NI UZUQ-UZUQ (DASHED) HOLATGA KELTIRISH LOGIKASI
    final Path dashedPath = Path();
    const double dashWidth = 4.0; // Uzuq chiziqning har bir bo'lagi uzunligi
    const double dashSpace = 4.0; // Chiziqlar orasidagi bo'shliq uzunligi

    // Path-ning har bir nuqtasini tahlil qilish uchun metric yaratamiz
    for (final PathMetric pathMetric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        // Chiziq bo'lagini ajratib olib, yangi dashedPath-ga qo'shamiz
        dashedPath.addPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }

    // Chiziq stillari
    final Paint linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Asosiy tekis chiziq o'rniga uzuq chiziqni chizamiz
    canvas.drawPath(dashedPath, linePaint);

    // 3. NEON CHIROQLARNI (GLOW DOTS) CHIZISH
    final List<Offset> points = [p1, p2, p3];

    for (var point in points) {
      // Neon tarqalish effekti
      final Paint glowPaint = Paint()
        ..color = const Color(0xFF00C2FF).withValues(alpha: 0.35)
        ..style = PaintingStyle.fill
        ..imageFilter = ImageFilter.blur(sigmaX: 8, sigmaY: 8);
      canvas.drawCircle(point, 14, glowPaint);

      // O'rtacha yorqin ko'k aylanacha
      final Paint cyanPaint = Paint()
        ..color = const Color(0xFF00C2FF)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(point, 6, cyanPaint);

      // Eng markazdagi oq nuqta
      final Paint whitePaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;
      canvas.drawCircle(point, 2.5, whitePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
