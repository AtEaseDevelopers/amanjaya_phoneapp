import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ErrorLogo extends StatelessWidget {
  const ErrorLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Lottie.asset('assets/anim/error.json', repeat: true);
  }
}
