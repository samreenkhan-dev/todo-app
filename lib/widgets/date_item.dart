import 'package:flutter/material.dart';

class DateItem extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  const DateItem({
    super.key,
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xff6C63FF);
    const Color gradientEnd = Color(0xff433D9B);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(right: 12, top: 5, bottom: 5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          // --- Selected Gradient vs Unselected Glass Style ---
          gradient: isSelected
              ? const LinearGradient(
            colors: [primaryColor, gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(22),

          // --- Premium Shadow Logic ---
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              )
            else
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],

          // --- Subtle Border for Unselected State ---
          border: isSelected
              ? null
              : Border.all(color: Colors.grey.shade100, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- Weekday (Mon, Tue...) ---
            Text(
              ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"][date.weekday - 1],
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w800,
                color: isSelected ? Colors.white.withOpacity(0.8) : Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 6),
            // --- Day Number (01, 02...) ---
            Text(
              date.day.toString().padLeft(2, '0'), // Adding leading zero for premium look
              style: TextStyle(
                fontSize: 22,
                height: 1, // Tight line height for modern look
                fontWeight: FontWeight.w900,
                color: isSelected ? Colors.white : const Color(0xff2D3436),
              ),
            ),

            // --- Indicator Dot ---
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 6),
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}