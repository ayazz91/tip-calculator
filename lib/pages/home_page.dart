import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pet_project/colorTheme/colors.dart';
import 'package:pet_project/pages/widgets/tip_chips.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final int? tip = 0;
  int selectedTip = 10;
  int? people = 1;

  final _numController = TextEditingController();

  @override
  void dispose() {
    _numController.dispose();
    super.dispose();
  }

  Future<void> saveBill(String value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('saved_bill', value);
  }

  Future<void> loadBill() async {
    final prefs = await SharedPreferences.getInstance();

    final savedBill = prefs.getString('saved_bill');

    if (savedBill != null) {
      _numController.text = savedBill;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    loadBill();
  }

  double calculateTip() {
    final bill = double.tryParse(_numController.text) ?? 0.0;
    return bill * selectedTip / 100;
  }

  double calculateTotal() {
    final bill = double.tryParse(_numController.text) ?? 0.0;
    return bill + calculateTip();
  }

  double calculatePerPerson() {
    final total = calculateTotal();
    return total / (people ?? 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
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
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '${calculateTip().toStringAsFixed(2)} ₸',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: accentGreen,
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Divider(color: transparentWhite, height: 1),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Итого к оплате',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: lightGreen,
                                    ),
                                  ),
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      '${calculateTotal().toStringAsFixed(2)} ₸',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 16),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'На человека',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: lightGreen,
                                    ),
                                  ),
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      '${calculatePerPerson().toStringAsFixed(2)} ₸',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 14),
                Container(
                  height: 125,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: white,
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
                          'Сумма счёта',
                          style: TextStyle(fontSize: 14, color: secondaryText),
                        ),
                        SizedBox(height: 4),
                        TextFormField(
                          controller: _numController,
                          maxLines: 1,
                          maxLength: 8,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(12),
                          ],
                          onChanged: (value) {
                            setState(() {});
                            saveBill(value);
                          },
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: const Color(0xFFF0F5F2),
                            suffixText: '₸',
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(
                                color: Color(0xFF16875B),
                              ),
                            ),

                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(
                                color: Color(0xFF16875B),
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: white,
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Процент чаевых',
                            style: TextStyle(
                              fontSize: 14,
                              color: secondaryText,
                            ),
                          ),
                          Spacer(),
                          Text(
                            '$selectedTip%',
                            style: TextStyle(fontSize: 16, color: primaryGreen),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [5, 10, 15, 20].map((percent) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: TipChips(
                                percent: percent,
                                isSelected: selectedTip == percent,
                                onTap: () {
                                  setState(() {
                                    selectedTip = percent;
                                  });
                                },
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: white,
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Количество человек',
                        style: TextStyle(fontSize: 14, color: secondaryText),
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (people! > 1) {
                              people = people! - 1;
                            }
                          });
                        },
                        icon: Icon(Icons.remove),
                      ),
                      Text(
                        '$people',
                        style: TextStyle(fontSize: 16, color: primaryGreen),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            people = people! + 1;
                          });
                        },
                        icon: Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _numController.clear();
                      selectedTip = 10;
                      people = 1;
                    });
                  },
                  child: Container(
                    height: 52,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: primaryGreen,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'Сбросить',
                        style: TextStyle(
                          fontSize: 16,
                          color: white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
