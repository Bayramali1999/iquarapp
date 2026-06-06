import 'package:flutter/material.dart';
import 'package:iquar_app/common/assets.dart';
import 'package:iquar_app/detail_screen/widget/custom_neon_tabbar.dart';
import 'package:iquar_app/detail_screen/widget/history_tab.dart';
import 'package:iquar_app/detail_screen/widget/main_widget.dart';
import 'package:iquar_app/detail_screen/widget/tex_contion_tab.dart';
import 'package:iquar_app/widgets/custom_appbar.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int tabBarIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: const CustomAppBar(title: 'Детали'),
      backgroundColor: const Color(0xFF030A10),
      body: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: Image.asset(Assets.bgDetail, fit: BoxFit.cover),
            ),
          ),

          Positioned.fill(
            child: Container(color: Colors.blue.withValues(alpha: 0.03)),
          ),

          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: Column(
                  children: [
                    CustomNeonTabBar(
                      tabs: const [
                        "Основные",
                        "Тех. состояние",
                        "История обслуживаний",
                      ],
                      selectedIndex: tabBarIndex,
                      onTabChanged: (index) {
                        setState(() {
                          tabBarIndex = index;
                        });
                      },
                    ),
                    Expanded(child: _buildTabContent()),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (tabBarIndex) {
      case 0:
        return const MainWidget();
      case 1:
        return const TexConditionTab();
      default:
        return const HistoryTab();
    }
  }
}
