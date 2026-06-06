import 'package:flutter/material.dart';
import 'package:iquar_app/common/assets.dart';
import 'package:iquar_app/detail_screen/widget/custom_neon_tabbar.dart';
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
      appBar: CustomAppBar(
        title: 'Детали',
      ),

      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.bgDetail),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.blue.withValues(alpha: 0.03),
              BlendMode.darken,
            ),
          ),
        ),
        child: Column(
          children: [
            CustomNeonTabBar(
              tabs: const [
                "Основные",
                "Тех. состояние",
                "История обслуживаний",
              ],
              onTabChanged: (index) {
                setState(() {
                  tabBarIndex = index;
                });
              },
            ),

            tabBarIndex == 0
                ? Expanded(child: MainWidget())
                : tabBarIndex == 1
                ? Expanded(child: TexConditionTab())
                : Column(children: []),
          ],
        ),
      ),
    );
  }
}
