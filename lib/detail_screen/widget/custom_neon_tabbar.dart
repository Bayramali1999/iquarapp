import 'dart:ui';
import 'package:flutter/material.dart';

class CustomNeonTabBar extends StatefulWidget {
  final List<String> tabs;
  final Function(int) onTabChanged;

  const CustomNeonTabBar({
    super.key,
    required this.tabs,
    required this.onTabChanged,
  });

  @override
  State<CustomNeonTabBar> createState() => _CustomNeonTabBarState();
}

class _CustomNeonTabBarState extends State<CustomNeonTabBar> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: List.generate(widget.tabs.length, (index) {
            final isSelected = _selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
                widget.onTabChanged(index);
              },
              child: Container(
                margin: EdgeInsets.only(
                  right: index == widget.tabs.length - 1 ? 0 : 10,
                ),
                // gap: 10px
                child: isSelected
                    ? _buildSelectedTab(widget.tabs[index])
                    : _buildUnselectedTab(widget.tabs[index]),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildSelectedTab(String text) {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF00D1FF),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D1FF).withValues(alpha: 0.6),
            blurRadius: 60,
            offset: Offset.zero,
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // 2. UNSELECTED TAB (Glassmorphism + Inset Shadows + Gradient Border)
  Widget _buildUnselectedTab(String text) {
    return SizedBox(
      height: 42,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16), // border-radius: 16px
        child: BackdropFilter(
          // backdrop-filter: blur(24px)
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: CustomPaint(
            painter: _GlassTabPainter(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Center(
                child: Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassTabPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final RRect rrect = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(16),
    );

    // A. BACKGROUND FILL (#0F172A03)
    final Paint bgPaint = Paint()
      ..color = const Color(0x030F172A)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(rrect, bgPaint);

    // B. INSET SHADOWS (Ichki soyalar)
    final Paint shadowPaint = Paint()..style = PaintingStyle.fill;

    // box-shadow: 1.78px 1.78px 6px 0px #00000080 inset;
    canvas.saveLayer(rect, Paint());
    shadowPaint.color = const Color(0x80000000);
    canvas.drawRRect(rrect, shadowPaint);
    shadowPaint.color = Colors.black;
    shadowPaint.blendMode = BlendMode.dstOut;
    canvas.drawRRect(rrect.shift(const Offset(1.78, 1.78)), shadowPaint);
    canvas.restore();

    // box-shadow: -1.19px -1.19px 4.75px 0px #FFFFFF2E inset;
    canvas.saveLayer(rect, Paint());
    shadowPaint.color = const Color(0x2EFFFFFF);
    shadowPaint.blendMode = BlendMode.srcOver;
    canvas.drawRRect(rrect, shadowPaint);
    shadowPaint.color = Colors.black;
    shadowPaint.blendMode = BlendMode.dstOut;
    canvas.drawRRect(rrect.shift(const Offset(-1.19, -1.19)), shadowPaint);
    canvas.restore();

    // box-shadow: 0px -0.59px 4.75px 0px #FFFFFF0F inset;
    canvas.saveLayer(rect, Paint());
    shadowPaint.color = const Color(0x0FFFFFFF);
    shadowPaint.blendMode = BlendMode.srcOver;
    canvas.drawRRect(rrect, shadowPaint);
    shadowPaint.color = Colors.black;
    shadowPaint.blendMode = BlendMode.dstOut;
    canvas.drawRRect(rrect.shift(const Offset(0, -0.59)), shadowPaint);
    canvas.restore();

    // C. BORDER GRADIENT (border-width: 1px)
    final Gradient gradient = LinearGradient(
      begin: const Alignment(-0.6, -0.8), // 148.21deg burchakka moslama
      end: const Alignment(0.6, 0.8),
      colors: [
        const Color(0x59CFD8E5), // rgba(207, 216, 229, 0.35)
        const Color(0x00454B5E), // rgba(69, 75, 94, 0)
        const Color(0x33A9B9ED), // rgba(169, 185, 237, 0.2)
        const Color(0x808290B9), // rgba(130, 144, 185, 0.5)
      ],
      stops: const [0.0552, 0.379, 0.7053, 1.007],
    );

    final Paint borderPaint = Paint()
      ..strokeWidth =
          1.0 // border-width: 1px
      ..style = PaintingStyle.stroke
      ..shader = gradient.createShader(rect);

    canvas.drawRRect(rrect, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
