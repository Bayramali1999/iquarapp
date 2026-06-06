import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';

class UzAutoPlate extends StatelessWidget {
  final String region; // Masalan: "01" (Toshkent)
  final String numbers; // Masalan: "777"
  final String letters; // Masalan: "AAA"

  const UzAutoPlate({
    super.key,
    required this.region,
    required this.numbers,
    required this.letters,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.black, width: 2.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 4),
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(width: 8),
            Text(
              region,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                height: -0.3,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontFamily: 'FE-FONT',
              ),
            ),
            SizedBox(width: 8),
            Container(
              width: 2,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(width: 8),
            Text(
              numbers,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                height: -0.3,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontFamily: 'FE-FONT',
              ),
            ),
            SizedBox(width: 12),
            Text(
              letters,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                height: -0.3,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontFamily: 'FE-FONT',
              ),
            ),
            SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SvgPicture.asset(Assets.flagUz, width: 13, height: 8),
                SizedBox(height: 2),

                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "UZ",
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff0099B5),
                  ),
                ),
              ],
            ),
            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
