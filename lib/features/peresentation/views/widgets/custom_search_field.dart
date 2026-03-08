import 'package:flutter/material.dart';

class CustomCitySearchField extends StatelessWidget {
  final TextEditingController controller;
  final void Function()? onPressed;
  final void Function(String)? onFieldSubmitted;

  const CustomCitySearchField({
    super.key,
    required this.controller,
    required this.onPressed,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,

      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: "Search city...",
        prefixIcon: const Icon(Icons.location_city),
        suffixIcon: IconButton(
          icon: const Icon(Icons.search),
          onPressed: onPressed,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onFieldSubmitted: onFieldSubmitted,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter city name";
        }
        return null;
      },
    );
  }
}
