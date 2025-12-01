import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data_provider.dart';

class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DataProvider>(context);

    return Column(
      children: [
        Text(
          'Width: ${provider.width.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Slider(
          value: provider.width,
          min: 50,
          max: 300,
          onChanged: (val) => provider.width = val,
        ),
        const SizedBox(height: 10),
        Text(
          'Height: ${provider.height.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Slider(
          value: provider.height,
          min: 50,
          max: 300,
          onChanged: (val) => provider.height = val,
        ),
        const SizedBox(height: 10),
        Text(
          'Radius: ${provider.radius.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Slider(
          value: provider.radius,
          min: 0,
          max: 150,
          onChanged: (val) => provider.radius = val,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}