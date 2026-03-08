import 'package:flutter/material.dart';

class CustomAdditonalWidget extends StatelessWidget {
  const CustomAdditonalWidget({
    super.key,
    required this.degree,
    required this.icon,
    required this.text,
    required this.iconColor,
  });
  final double degree;
  final IconData icon;
  final String text;
  final Color iconColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$degree°',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5),
        Icon(icon, size: 30, color: iconColor),
        SizedBox(height: 5),
        Text(text, style: TextStyle(fontSize: 16)),
        SizedBox(height: 5),
      ],
    );
  }
}
