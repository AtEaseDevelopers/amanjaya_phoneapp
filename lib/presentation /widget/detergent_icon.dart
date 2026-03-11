import 'package:flutter/material.dart';
import 'package:flutter_one/ui/widget/image_view.dart';

class DetergentIcon extends StatelessWidget {
  const DetergentIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: UIImageView.asset(
        width: 70.0,
        height: 70.0,
        assetPath: "assets/images/detergent.png",
      ),
    );
  }
}
