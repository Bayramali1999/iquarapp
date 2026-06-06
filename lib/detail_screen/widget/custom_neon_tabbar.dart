import 'dart:ui';
import 'package:flutter/material.dart';

class CustomNeonTabBar extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const CustomNeonTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54, // TabBar uchun optimal balandlik
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        // Chapga va o'ngga skrol bo'lishi uchun
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = index == selectedIndex;

            return Padding(
              padding: const EdgeInsets.only(right: 12),
              // Elementlar orasidagi masofa
              child: GestureDetector(
                onTap: () => onTabChanged(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    // Neon ko'k yaltirash effekti (Glow) faqat tanlangan element uchun
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: const Color(
                                0xFF00D1FF,
                              ).withValues(alpha: 0.4),
                              blurRadius: 20,
                              spreadRadius: 1,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : [],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          // Tanlangan element yorqin ko'k, tanlanmagani to'q shaffof fonda
                          color: isSelected
                              ? const Color(0xFF00D1FF)
                              : const Color(0xFF0D161F).withValues(alpha: 0.6),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF00D1FF)
                                : Colors.white.withValues(alpha: 0.08),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            // Matn rangi fon rangiga qarab o'zgaradi
                            color: isSelected
                                ? const Color(0xFF030A10)
                                : Colors.white,
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
