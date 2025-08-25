import 'package:flutter/material.dart';

import 'custom_button.dart';
import 'field_otp.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'OTP Form',
        ),
        centerTitle: true,
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const FlutterLogo(
            size: 230,
          ),
          const Text(
            'Saisir le code à 5 chiffres que vous avez reçu par SMS pour valider votre inscription',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.black54),
          ),
          const SizedBox(height: 25,),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FieldOTP(),
              FieldOTP(),
              FieldOTP(),
              FieldOTP(),
              FieldOTP(),
            ],
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: const CustomButton()
                ),
                GestureDetector(
                  onTap: () {},
                  child: const CustomButton(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
