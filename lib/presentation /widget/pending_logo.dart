import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PendingLogo extends StatelessWidget {
  const PendingLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Lottie.asset('assets/anim/pending.json', repeat: true);
  }
}
