import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 50,
      width: 150,
      decoration: BoxDecoration(
        color: Colors.teal,
        border: Border.all(
          color: Colors.teal,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        'Valider',
        style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: Colors.black54),
      ),
    );
  }
}
