import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyBoxLogo extends StatelessWidget {
  const EmptyBoxLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Lottie.asset('assets/anim/emptyBox.json', repeat: true);
  }
}
