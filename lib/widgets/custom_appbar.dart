import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // SystemUiOverlayStyle uchun shuni qo'shamiz
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquar_app/common/assets.dart';
import 'package:iquar_app/widgets/glass_stoke_container.dart';

import 'navigation_extension.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final Widget? bottom;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Status bar ikonalarini oq qilish sozlamalari
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Status bar fonini shaffof qiladi
        statusBarIconBrightness: Brightness.light, // Android uchun belgilarni oq qiladi
        statusBarBrightness: Brightness.dark, // iOS uchun belgilarni oq qiladi
      ),
      child: Container(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        color: Colors.transparent,
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min, // Keraksiz joy egallamasligi uchun min qilamiz
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: GlassCircleButton(
                      width: 36,
                      height: 36,
                      child: OutlinedButton(
                        onPressed: onBackPressed ?? () => context.pop(), // Agar tashqaridan amal berilmagan bo'lsa pop bo'ladi
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          side: BorderSide.none,
                          shape: const CircleBorder(),
                          padding: EdgeInsets.zero,
                        ),
                        child: SvgPicture.asset(Assets.appbarArrow),
                      ),
                    ),
                  ),

                  // Matn chapdagi orqaga qaytish tugmasi hisobiga o'ngga surilib qolmasligi uchun
                  // va aynan ekranning roppa-rosa markazida (center) turishi uchun
                  // o'ng tomondan ham xuddi shuncha (36px) bo'sh joy qoldiramiz:
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 36.0),
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (bottom != null) ...[
                const SizedBox(height: 12), // Agar bottom vidjeti bo'lsa oraliq masofa
                bottom!,
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Standart AppBar balandligini belgilaymiz (SafeArea'dan tashqari qismi)
  @override
  Size get preferredSize => Size.fromHeight(bottom != null ? 120.0 : 72.0); // Agar bottom bo'lsa balandlikni avtomat moslaymiz
}