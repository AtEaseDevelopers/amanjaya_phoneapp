import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/view_state/error_view.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_logo.dart';

class ErrorStateWidget extends StatelessWidget {
  final ErrorState state;

  const ErrorStateWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state.exception is ConnectionTimeoutException || state.exception is NoConnectionException) {
      return Column(
        children: [
          ErrorLogo(),
          const SizedBox(height: 4.0),
          UIText.text(text: context.string(Label.error_text_networkerror)),
        ],
      );
    }
    return ErrorView(message: context.string(state.message ?? Label.error_text_somethingwentwrong));
  }
}
