import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iquar_app/common/assets.dart';
import 'package:iquar_app/detail_screen/widget/card_front.dart';
import 'package:iquar_app/detail_screen/widget/uz_auto_plate.dart';

import 'card_back.dart';

class MainWidget extends StatefulWidget {
  const MainWidget({super.key});

  @override
  State<MainWidget> createState() => _MainWidgetState();
}

class _MainWidgetState extends State<MainWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 48),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20), // Burchaklarni yumaloqlash
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00D1FF).withValues(alpha: 0.3),
                  blurRadius: 40,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: const Color(0xFF00D1FF).withValues(alpha: 0.1),
                  blurRadius: 15,
                  spreadRadius: -2,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(Assets.car, fit: BoxFit.cover),
            ),
          ),
          SizedBox(height: 24),
          UzAutoPlate(region: '01', numbers: '777', letters: 'AAA'),
          SizedBox(height: 24),

          FlipCard(
            fill: Fill.fillBack,
            direction: FlipDirection.HORIZONTAL,
            side: CardSide.FRONT,
            front: CardFront(),
            back: CardBack(),
          ),
          SizedBox(height: 8),
          SvgPicture.asset(Assets.finger, width: 34),
          SizedBox(height: 16),
          Text(
            "Нажмите чтобы перевернуть и \nпосмотреть обратную сторону",
            style: TextStyle(fontSize: 16, color: Color(0xffD1D5DB)),
          ),
        ],
      ),
    );
  }
}
