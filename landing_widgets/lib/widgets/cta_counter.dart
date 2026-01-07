import 'package:flutter/material.dart';
class CtaCounter extends StatefulWidget {
  const CtaCounter({super.key});

  @override
  State<CtaCounter> createState() => _CtaCounterState();
}

class _CtaCounterState extends State<CtaCounter> {
  int clickCount = 0; // STATE LOCAL

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Nombre de clics : $clickCount',
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            setState(() {
              clickCount++; // modification du state
            });
          },
          child: const Text('CTA - Cliquer'),
        ),
      ],
    );
  }
}









