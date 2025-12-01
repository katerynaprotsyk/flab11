import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data_provider.dart';

class ConfiguredContainer extends StatelessWidget {
  const ConfiguredContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DataProvider>(context);

    return Container(
      width: provider.width,
      height: provider.height,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(provider.radius),
        ),
      ),
    );
  }
}