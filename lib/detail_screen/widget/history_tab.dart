import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';
import 'package:iquar_app/detail_screen/widget/custom_neo_button.dart';
import 'package:iquar_app/detail_screen/widget/operation_widget.dart';
import 'package:iquar_app/detail_screen/widget/percentage_circle_widget.dart';
import 'package:iquar_app/detail_screen/widget/uz_auto_plate.dart';

class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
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
            color: Color(0xFFE9AC0D),
            percentage: "60.75",
            engine: "90",
            oil: "30",
            breaks: "65",
            vhicle: "11",
          ),
          SizedBox(height: 24),

          CustomNeonAlertButton(
            title: "Просрочен срок замены шин",
            value: "200 км",
            neonColor: const Color(0xFFFF4D4D),
            onTap: () {
              print("Shina almashtirish bo'limiga o'tildi");
            },
          ),

          CustomNeonAlertButton(
            title: "До замены масла осталось",
            value: "3 520 км",
            neonColor: const Color(0xFFFFB800),
            onTap: () {
              print("Moy almashtirish bo'limiga o'tildi");
            },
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
            totalKm: "65 850",
            afterKm: "1 240",
            middleKm: "41",
          ),
          SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(Assets.infoCircle),
              SizedBox(width: 4),
              Expanded(
                child: Text(
                  maxLines: 4,
                  "Инфомация может быть не точна, ИИ собирает данные и предсказания опираясь на ваши предоставленные данные",
                  style: TextStyle(color: Color(0xff9CA3AF), fontSize: 13),
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}
