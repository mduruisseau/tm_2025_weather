import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Chargement en cours...'),
        const SizedBox(height: 8),
        const CircularProgressIndicator(),
      ],
    );
  }
}
