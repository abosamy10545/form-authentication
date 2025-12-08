import 'package:flutter/material.dart';
import 'package:task_form_authentication/splash/splash_screen.dart';

class RowButtonEntercode extends StatefulWidget {
  const RowButtonEntercode({super.key});

  @override
  State<RowButtonEntercode> createState() => _RowButtonEntercodeState();
}

class _RowButtonEntercodeState extends State<RowButtonEntercode> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SplashScreen()),
            );
          },
          child: Container(
            alignment: Alignment.center,
            width: 139,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Color(0xff4280EF),
            ),
            child: Text(
              'Confirm',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () {},
          child: Container(
            alignment: Alignment.center,
            width: 139,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xff4280EF)),
              color: Colors.white,
            ),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xff4280EF),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
