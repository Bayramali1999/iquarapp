import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';

class CardBack extends StatelessWidget {
  const CardBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xff040811).withValues(alpha: .1),
        border: Border.all(
          color: Color(0xff040811).withValues(alpha: 1),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage(Assets.licenceBg),
            fit: BoxFit.contain,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 4),
                SvgPicture.asset(Assets.nine),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.ten),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.eleven),
                SizedBox(height: 14),
                SvgPicture.asset(Assets.twelve),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.thridteen),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.fourteen),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.fifteen),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.sixteen),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.seventeen),
                SizedBox(height: 8),
                SvgPicture.asset(Assets.eightteen),
                SizedBox(height: 12),
                SvgPicture.asset(Assets.nineteen),
              ],
            ),
            SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "9.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "2025",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  children: [
                    Text(
                      "10.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "YENGIL SEDAN",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  children: [
                    Text(
                      "11.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "XWB5V319DFA569599 / RAKAMSIZ",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),

                Row(
                  children: [
                    Text(
                      "12.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "1 765.00 (KG)",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "13.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "1 365.00 (KG)",
                      softWrap: true,
                      maxLines: 3,
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  children: [
                    Text(
                      "14.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "B15D211151182DFCX0003",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  children: [
                    Text(
                      "15.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "106",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  children: [
                    Text(
                      "16.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "BENZIN",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  children: [
                    Text(
                      "17.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "5",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  children: [
                    Text(
                      "18.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "0",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "19.",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "КЭГ АЛМАШТИРИШ 30.03.2025\nNº6492449 01760AEA",
                      style: TextStyle(
                        letterSpacing: -0.02,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
