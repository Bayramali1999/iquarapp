import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCircleButton extends StatelessWidget {
  final Widget? child;
  final VoidCallback? onTap;
  final double width;
  final double height;

  const GlassCircleButton({
    super.key,
    this.child,
    this.onTap,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        height: height,
        child: ClipOval(
          // border-radius: 100px (Aylana shakli)
          child: BackdropFilter(
            // backdrop-filter: blur(24px)
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: CustomPaint(
              painter: _GlassCirclePainter(),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = size.width / 2;

    final Paint bgPaint = Paint()
      ..color = const Color(0x030F172A)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, bgPaint);

    final Paint shadowPaint = Paint()..style = PaintingStyle.fill;

    canvas.saveLayer(rect, Paint());
    shadowPaint.color = const Color(0x80000000);
    canvas.drawCircle(center, radius, shadowPaint);
    shadowPaint.color = Colors.black;
    shadowPaint.blendMode = BlendMode.dstOut;
    canvas.drawCircle(center + const Offset(1.78, 1.78), radius, shadowPaint);
    canvas.restore();

    canvas.saveLayer(rect, Paint());
    shadowPaint.color = const Color(0x2EFFFFFF);
    shadowPaint.blendMode = BlendMode.srcOver;
    canvas.drawCircle(center, radius, shadowPaint);
    shadowPaint.color = Colors.black;
    shadowPaint.blendMode = BlendMode.dstOut;
    canvas.drawCircle(center + const Offset(-1.19, -1.19), radius, shadowPaint);
    canvas.restore();

    // box-shadow: 0px -0.59px 4.75px 0px #FFFFFF0F inset;
    canvas.saveLayer(rect, Paint());
    shadowPaint.color = const Color(0x0FFFFFFF);
    shadowPaint.blendMode = BlendMode.srcOver;
    canvas.drawCircle(center, radius, shadowPaint);
    shadowPaint.color = Colors.black;
    shadowPaint.blendMode = BlendMode.dstOut;
    canvas.drawCircle(center + const Offset(0, -0.59), radius, shadowPaint);
    canvas.restore();

    // 3. BORDER GRADIENT (border-width: 1px)
    // linear-gradient(148.21deg, ...)
    final Gradient gradient = LinearGradient(
      begin: const Alignment(-0.6, -0.8), // ~148 deg burchakka moslashtirildi
      end: const Alignment(0.6, 0.8),
      colors: [
        const Color(0x59CFD8E5), // rgba(207, 216, 229, 0.35) -> 35% oqish-ko'k
        const Color(0x00454B5E), // rgba(69, 75, 94, 0) -> Shaffof
        const Color(0x33A9B9ED), // rgba(169, 185, 237, 0.2) -> 20% binafsharang
        const Color(0x808290B9), // rgba(130, 144, 185, 0.5) -> 50% ko'k
      ],
      stops: const [
        0.0552,
        0.379,
        0.7053,
        1.007,
      ], // CSS dagi foiz ko'rsatkichlari
    );

    final Paint borderPaint = Paint()
      ..strokeWidth =
          1.0 // border-width: 1px
      ..style = PaintingStyle.stroke
      ..shader = gradient.createShader(rect);

    // Border ichkariga qarab qisqarishi uchun radiusdan yarim piksel ayiramiz
    canvas.drawCircle(center, radius - 0.5, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
