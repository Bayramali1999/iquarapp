import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';

class CardFront extends StatelessWidget {
  const CardFront({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xff040811).withValues(alpha: .1),
        border: Border.all(
          color: Color(0xff040811).withValues(alpha: 1),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SvgPicture.asset(Assets.flagUz, width: 53.73, height: 36.6),
              Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 8),
                      SvgPicture.asset(Assets.uzbekistan),
                      SizedBox(width: 12),
                      SvgPicture.asset(Assets.avtotransport),
                      SizedBox(width: 4),
                      SvgPicture.asset(Assets.vehicleLicence),
                    ],
                  ),
                  SizedBox(child: SvgPicture.asset(Assets.licenceLine)),
                ],
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              image: const DecorationImage(
                image: AssetImage(Assets.licenceBg),
                fit: BoxFit.contain,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "1.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "01 777 AAA",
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
                          "2.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "CHEVROLET MALIBU XL",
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
                          "3.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "OQ SUMMIT WHITE",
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
                          "4.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "AZIZOV AZIZ AZIZOVICH",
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "5.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "TOSHKENT SHAHRI SHAYXONTOHUR \nTUMANI BERUNIY 49A",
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
                    SizedBox(height: 8),

                    Row(
                      children: [
                        Text(
                          "6.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "30.03.2025",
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
                          "7.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "SHAYXONTOHUR IIB",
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
                          "8.",
                          style: TextStyle(
                            letterSpacing: -0.02,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "3193920991",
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
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SvgPicture.asset(Assets.locations, width: 102),
                    SizedBox(height: 24),
                    SvgPicture.asset(Assets.uzbLogo, width: 61),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
