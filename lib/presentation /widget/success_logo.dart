import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SuccessLogo extends StatelessWidget {
  const SuccessLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Lottie.asset('assets/anim/success.json', repeat: true);
  }
}
