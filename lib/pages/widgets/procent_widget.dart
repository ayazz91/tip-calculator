import 'package:flutter/material.dart';
import 'package:pet_project/colorTheme/colors.dart';

class procentWidget extends StatelessWidget {
  const procentWidget({super.key, required this.selectedTip});

  final int selectedTip;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F5F2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: selectedTip / 100,
        child: Container(
          decoration: BoxDecoration(
            color: primaryGreen,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
