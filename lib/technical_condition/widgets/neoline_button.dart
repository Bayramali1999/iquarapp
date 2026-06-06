import 'dart:ui';
import 'package:flutter/material.dart';

class NeonHalolButton extends StatelessWidget {
  final VoidCallback onTap;

  const NeonHalolButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Center(
        child: Container(
          width: double.infinity,
          height: 62,
          // Rasmdagi tugma balandligi
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            // 1. Tugma chetidagi yorqin neon ko'k chegara (Border Gradient)
            borderRadius: BorderRadius.circular(32), // To'liq kapsula shakli
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF00C2FF), // Yuqori chap burchak juda yorqin ko'k
                Color(0xFF00465F), // Pastki o'ng burchak to'qroq ko'k
              ],
            ),
            boxShadow: [
              // 2. Tashqi neon yaltirash effekti (Glow)
              BoxShadow(
                color: const Color(0xFF00C2FF).withValues(alpha: 0.25),
                blurRadius: 20,
                spreadRadius: 1,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          // Ichki hoshiya hosil qilish uchun 1.5px padding beramiz
          padding: const EdgeInsets.all(1.5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30.5),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                // 3. Tugmaning ichki to'q shaffof foni
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.5),
                  color: const Color(0xFF04151F).withValues(alpha: 0.85),
                ),
                child: const Center(
                  child: Text(
                    'Перейти в раздел “Halol” авто',
                    style: TextStyle(
                      color: Color(0xFF00D1FF), // Matn ham neon ko'k rangda
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
