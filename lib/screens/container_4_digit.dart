import 'package:flutter/material.dart';

class Container4Digit extends StatefulWidget {
  const Container4Digit({super.key});

  @override
  State<Container4Digit> createState() => _Container4DigitState();
}

class _Container4DigitState extends State<Container4Digit> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 77,
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Color(0xffE3E3E3)),
        borderRadius: BorderRadius.circular(4),
        color: Color(0xffF5F5F5),
      ),
    );
  }
}
