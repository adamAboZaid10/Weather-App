import 'package:flutter/material.dart';
import 'package:weather_app/core/widgets/custom_additional_widget.dart';

class CustomAdditionalInfo extends StatelessWidget {
  const CustomAdditionalInfo({
    super.key,
    required this.windSpead,
    required this.humidiy,
    required this.pressure,
    required this.maxTemp,
    required this.iconColor,
  });
  final double windSpead;
  final double humidiy;
  final double pressure;
  final double maxTemp;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Text(
            'Additional Information',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 70),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomAdditonalWidget(
                degree: windSpead,
                icon: Icons.speed,
                text: 'Wind Speed',
                iconColor: iconColor,
              ),
              CustomAdditonalWidget(
                degree: pressure,
                icon: Icons.compress,
                text: 'pressure',
                iconColor: iconColor,
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomAdditonalWidget(
                degree: humidiy,
                icon: Icons.water_drop,
                text: 'Humidity',
                iconColor: iconColor,
              ),
              CustomAdditonalWidget(
                degree: maxTemp,
                icon: Icons.thermostat,
                text: 'Max temp',
                iconColor: iconColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
