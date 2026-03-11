import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/ui/widget/view_ready.dart';
import 'package:flutter_one/ui/widget/view_resume.dart';
import 'package:ice/extension/utility_extension.dart';

class LocationUpdater extends StatefulWidget {
  const LocationUpdater({super.key, required this.child});

  final Widget child;

  @override
  State<LocationUpdater> createState() => _LocationUpdaterState();
}

class _LocationUpdaterState extends State<LocationUpdater> with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      utils.location.getCurrentLocation();
    }
  }

  @override
  Widget build(BuildContext context) {
    return UIViewResume(
      onResume: () {
        utils.location.getCurrentLocation();
      },
      child: widget.child,
    );
  }
}
