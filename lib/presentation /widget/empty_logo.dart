import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyLogo extends StatelessWidget {
  const EmptyLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Lottie.asset('assets/anim/empty.json', repeat: true);
  }
}
