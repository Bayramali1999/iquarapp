import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';
import 'package:iquar_app/detail_screen/widget/operation_widget.dart';
import 'package:iquar_app/detail_screen/widget/percentage_circle_widget.dart';
import 'package:iquar_app/detail_screen/widget/uz_auto_plate.dart';
import 'package:iquar_app/technical_condition/widgets/neoline_button.dart';
import 'package:iquar_app/widgets/custom_appbar.dart';

class TechnicalConditionScreen extends StatefulWidget {
  const TechnicalConditionScreen({super.key});

  @override
  State<TechnicalConditionScreen> createState() =>
      _TechnicalConditionScreenState();
}

class _TechnicalConditionScreenState extends State<TechnicalConditionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Техническое состояние'),
      backgroundColor: const Color(0xFF030A10),

      body: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: Image.asset(
                Assets.bgDetail,
                fit: BoxFit.cover,
                // ColorFilter o'rniga oddiy opacity berilgan Container ham og'irlikni kamaytiradi
              ),
            ),
          ),

          Positioned.fill(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 48),
                  // Mashina rasmi uchun ham RepaintBoundary foyda beradi
                  RepaintBoundary(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF00D1FF,
                            ).withValues(alpha: 0.3),
                            blurRadius: 40,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(Assets.car, fit: BoxFit.cover),
                      ),
                    ),
                  ),

                  Column(
                    children: [
                      SizedBox(height: 36),
                      UzAutoPlate(region: "01", numbers: "777", letters: "AAA"),
                      SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(Assets.refreshCw),
                          SizedBox(width: 8),
                          Text(
                            "Последнее обновление: 15.04.2026 16:44",
                            style: TextStyle(color: Color(0xff9CA3AF)),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      CarDashboardUi(
                        color: null,
                        engine: null,
                        oil: null,
                        breaks: null,
                        vhicle: null,
                        percentage: null,
                      ),
                      SizedBox(height: 24),
                      Row(
                        children: [
                          Text(
                            "Эксплуатация",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      MileageStatsDashboard(
                        totalKm: null,
                        afterKm: null,
                        middleKm: null,
                      ),
                      SizedBox(height: 24),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(Assets.infoCircle),
                          SizedBox(width: 4),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                text:
                                    "Для отслеживания технического состояния вашего автомобиля заполните раздел",
                                style: TextStyle(
                                  color: Color(0xff9CA3AF),
                                  fontSize: 13,
                                ),
                                children: [
                                  TextSpan(
                                    text: " “Halol” авто ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(text: "или воспользуйтесь"),
                                  TextSpan(
                                    text:
                                        " любой услугой сервиса которые является партнером iQuaRix",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                    ],
                  ),
                  const SizedBox(height: 24),
                  NeonHalolButton(onTap: () {}),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
