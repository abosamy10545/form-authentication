import 'package:flutter/material.dart';
import 'package:task_form_authentication/screens/signin_screen.dart';

class SigninButton extends StatelessWidget {
  const SigninButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SigninScreen()),
        );
      },
      child: Container(
        alignment: Alignment.center,
        width: MediaQuery.of(context).size.width,
        height: 48,
        decoration: BoxDecoration(
          color: Color(0xff4280EF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          'Sign in',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
