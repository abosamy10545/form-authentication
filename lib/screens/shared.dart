import 'package:flutter/material.dart';

class ContainerSignin extends StatelessWidget {
  const ContainerSignin({super.key, required this.image, required this.text});
  final String image;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      // alignment: Alignment.center,
      width: MediaQuery.of(context).size.width,
      height: 48,
      decoration: BoxDecoration(
        border: BoxBorder.all(width: 1, color: Color(0xff4280EF)),
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(image: AssetImage(image)),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              color: Color(0xff4280EF),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
