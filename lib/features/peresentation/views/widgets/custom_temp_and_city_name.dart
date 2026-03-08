import 'package:flutter/material.dart';

class CustomTempAndCityName extends StatelessWidget {
  const CustomTempAndCityName({
    super.key,
    required this.nameCity,
    required this.temp,
    required this.icon,
  });
  final String nameCity;
  final num temp;
  final Widget icon;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        icon,
        SizedBox(height: 20),
        Text(
          '$temp',
          style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(nameCity, style: TextStyle(fontSize: 30, color: Colors.grey)),
      ],
    );
  }
}
