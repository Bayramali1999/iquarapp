import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';
import 'dart:math' as math;
import 'dart:ui';

import 'package:iquar_app/common/colors.dart';

class CarDashboardUi extends StatelessWidget {
  const CarDashboardUi({
    super.key,
    this.color,
    this.engine,
    this.oil,
    this.breaks,
    this.vhicle,
    this.percentage,
  });

  final String? percentage;
  final Color? color;
  final String? engine;
  final String? oil;
  final String? breaks;
  final String? vhicle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 216,
            height: 216,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: (color ?? const Color(0xFF9CA3AF)).withValues(
                    alpha: 0.15,
                  ),
                  blurRadius: 60,
                  spreadRadius: 20,
                ),
              ],
            ),
          ),

          SizedBox(
            width: 216,
            height: 216,
            child: CustomPaint(painter: DashboardCirclePainter(color: color)),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(Assets.rotation),
              SizedBox(height: 10),
              Text(
                percentage ?? '--',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),
              SvgPicture.asset(Assets.percentage),
            ],
          ),

          Positioned(
            left: 32,
            top: 0,
            child: _buildDashboardCard(
              title: "Двигатель",
              value: engine,
              icon: Assets.dvigatel, // Dvigatelga o'xshash icon
            ),
          ),

          // Yuqori O'ng: Maslo
          Positioned(
            right: 32,
            top: 0,
            child: _buildDashboardCard(
              title: "Масло",
              value: oil,
              icon: Assets.oil, // Moy tomchisi simvoli
            ),
          ),

          Positioned(
            left: 32,
            bottom: 0,
            child: _buildDashboardCard(
              title: "Тормоза",
              value: breaks,
              icon: Assets.stop, // Tormoz diski simvoli
            ),
          ),

          // Pastki O'ng: Shini
          Positioned(
            right: 32,
            bottom: 0,
            child: _buildDashboardCard(
              title: "Шины",
              value: vhicle,
              icon: Assets.vhicel, // Shina ramzi
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard({
    required String title,
    required String? value,
    required String icon,
  }) {
    Color? chekColor;
    if (value != null && value.isNotEmpty) {
      double values = double.tryParse(value) ?? 0.0;
      if (values >= 85) {
        chekColor = AppColors.good;
      } else if (values > 50 && values < 85) {
        chekColor = AppColors.middle;
      } else {
        chekColor = AppColors.wrong;
      }
    } else {
      chekColor = Color(0xFF9CA3AF);
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: 140,
          height: 62,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF0B151E).withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: (chekColor).withValues(
                alpha: 0.12,
              ),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              SvgPicture.asset(icon, color: chekColor),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${value ?? "--"}%",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardCirclePainter extends CustomPainter {
  DashboardCirclePainter({this.color});

  Color? color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final outerPaint = Paint()
      ..color = (color ?? const Color(0xFF9CA3AF)).withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawCircle(center, radius, outerPaint);

    final mainPaint = Paint()
      ..color = color ?? const Color(0xFF9CA3AF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius - 8);
    canvas.drawArc(
      rect,
      -math.pi / 1.3, // Boshlanish burchagi
      math.pi * 2, // Aylanish uzunligi
      false,
      mainPaint,
    );

    final glowPaint = Paint()
      ..color = (color ?? const Color(0xFF9CA3AF)).withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..imageFilter = ImageFilter.blur(
        sigmaX: 4,
        sigmaY: 4,
      ); // Halqani o'zini xiralashtirib neon qilish
    canvas.drawArc(rect, -math.pi / 1.3, math.pi * 1.54, false, glowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
