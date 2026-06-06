import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';
import 'package:iquar_app/qr_screen/widgets/border_corner_pointer.dart';
import 'package:iquar_app/widgets/custom_appbar.dart';
import 'package:iquar_app/widgets/glass_stoke_container.dart';

class QrScreen extends StatefulWidget {
  const QrScreen({super.key});

  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBar(title: 'Сканировать QR-код'),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.qrBg),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.6),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: ScannerPainter())),
              Center(
                child: SizedBox(
                  height: 280,
                  child: SvgPicture.asset(Assets.logo, fit: BoxFit.contain),
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 32.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GlassCircleButton(
              width: 60,
              height: 60,
              child: SvgPicture.asset(Assets.thunder),
            ),
            GlassCircleButton(
              width: 60,
              height: 60,
              child: SvgPicture.asset(Assets.refresh),
            ),
          ],
        ),
      ),
    );
  }
}
