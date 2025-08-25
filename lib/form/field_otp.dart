import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FieldOTP extends StatelessWidget {
  const FieldOTP({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 78,
      width: 60,
      child: TextField(
        onChanged: (value) {
          if (value.length == 1) {
            FocusScope.of(context).nextFocus();
          }
        },
        decoration: const InputDecoration(
          hintText: '0',
          hintStyle: TextStyle(
            fontSize: 20,
          ),
          // enabledBorder: OutlineInputBorder(
          //     borderRadius: BorderRadius.all(Radius.circular(12)))
        ),
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
        ],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
      ),
    );
  }
}
