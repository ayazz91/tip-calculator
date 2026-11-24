import 'package:flutter/material.dart';
import 'package:pet_project/colorTheme/colors.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Калькулятор чаевых',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Text(
                'Посчитайте чаевые и разделите счёт',
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 14),
              Container(
                height: 195,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: darkGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 24,
                    bottom: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Размер чаевых',
                        style: TextStyle(fontSize: 14, color: lightGreen),
                      ),
                      Text(
                        '1879 \₸',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: accentGreen,
                        ),
                      ),
                      SizedBox(height: 4),
                      Divider(color: transparentWhite, height: 1),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Итого к оплате',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: lightGreen,
                                ),
                              ),
                              Text(
                                '14 375 \₸',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: white,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 60),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'На человека',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: lightGreen,
                                ),
                              ),
                              Text(
                                '3 594 \₸',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: white,
                                ),
                              ),
                            ],
                          ),
                        ],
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
