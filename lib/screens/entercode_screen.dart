import 'package:flutter/material.dart';
import 'package:task_form_authentication/screens/container_4_digit.dart';
import 'package:task_form_authentication/screens/row_button_entercode.dart';

class EntercodeScreen extends StatefulWidget {
  const EntercodeScreen({super.key});

  @override
  State<EntercodeScreen> createState() => _EntercodeScreenState();
}

class _EntercodeScreenState extends State<EntercodeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Spacer(),
            Container(
              width: double.infinity,
              height: 298,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Color(0xffE3E3E3)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3),
                  ),
                ],
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enter 4 digit code',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'A four-digit code should have come to your email address that you indicated.',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container4Digit(),
                        Container4Digit(),
                        Container4Digit(),
                        Container4Digit(),
                      ],
                    ),
                    const SizedBox(height: 35),
                    RowButtonEntercode(),
                  ],
                ),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
