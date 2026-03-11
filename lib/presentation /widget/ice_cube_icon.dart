import 'package:flutter/material.dart';
import 'package:flutter_one/ui/widget/image_view.dart';

class IceCubeIcon extends StatelessWidget {
  const IceCubeIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return UIImageView.asset(
      width: 86.0,
      height: 86.0,
      assetPath: "assets/images/ice-cube.png",
    );
  }
}
