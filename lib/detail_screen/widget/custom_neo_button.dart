import 'dart:ui';
import 'package:flutter/material.dart';

class CustomNeonAlertButton extends StatelessWidget {
  final String title; // Chap tomondagi matn
  final String value; // O'ng tomondagi raqam/qiymat
  final Color neonColor; // Neon chiroq rangi (Qizil, sariq, ko'k va h.k.)
  final VoidCallback onTap; // Bosilgandagi amal

  const CustomNeonAlertButton({
    super.key,
    required this.title,
    required this.value,
    required this.neonColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 68,
        // Rasmdagi ideal balandlik
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          // Chap tarafdagi neon chiroqning tashqi yaltirashi (Glow effekti)
          boxShadow: [
            BoxShadow(
              color: neonColor.withValues(alpha: 0.25),
              blurRadius: 15,
              spreadRadius: -2,
              offset: const Offset(
                -4,
                0,
              ), // Soyani faqat chap tomonga chiqarish
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // 1. Shishasimon (Glassmorphic) orqa fon
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFF0D161F).withValues(alpha: 0.75),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.05),
                      width: 1,
                    ),
                  ),
                ),
              ),

              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 4, // Neon chiziq qalinligi
                  decoration: BoxDecoration(
                    color: neonColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                    // Ichki yorqinlik
                    boxShadow: [
                      BoxShadow(
                        color: neonColor,
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),

              // 3. Kontent (Matnlar va qiymatlar)
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Chap tomondagi ogohlantirish matni
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Text(
                        value,
                        style: TextStyle(
                          color: neonColor,
                          // Raqam ham neon rangda yonadi
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                          shadows: [
                            Shadow(
                              color: neonColor.withValues(alpha: 0.5),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
