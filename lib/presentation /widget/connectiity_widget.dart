import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:ice/extension/service_extension.dart';

class ConnectivityWidget extends StatefulWidget {
  const ConnectivityWidget({super.key, required this.child});

  final Widget child;

  @override
  State<ConnectivityWidget> createState() => _ConnectivityWidgetState();
}

class _ConnectivityWidgetState extends State<ConnectivityWidget> {
  late StreamSubscription<List<ConnectivityResult>> subscription;

  @override
  void initState() {
    super.initState();

    subscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      // Received changes in available connectivity types!
      bool connected = result.isNotEmpty && result.where((e) => e == ConnectivityResult.none).isEmpty;
      if (connected) {
        services.delivery.submitPendingOrder();
      }
    });
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
