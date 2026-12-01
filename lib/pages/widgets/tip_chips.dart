import 'package:flutter/material.dart';
import 'package:pet_project/colorTheme/colors.dart';


class TipChips extends StatelessWidget {
  final int percent;
  final bool isSelected;
  final VoidCallback onTap;
  const TipChips({
    super.key,
    required this.percent,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 65,
        height: 45,
        decoration: BoxDecoration(
          color: isSelected ? primaryGreen : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? primaryGreen : secondaryText),
        ),
        child: Center(
          child: Text(
            '$percent%',
            style: TextStyle(
              color: isSelected ? Colors.white : primaryGreen,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
