import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/keyboard.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:flutter_one/ui/widget/view_ready.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:ice/extension/viewmodel_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/home_screen.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/language_toggle.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIViewReady(
      onReady: () {
        viewModels.creditNote.clearCache();
        viewModels.inventory.clearCache();
        viewModels.statistic.clearCache();
        viewModels.trip.clearCache();
      },
      child: Stack(
        children: [
          UIImageView.asset(
            width: double.infinity,
            assetPath: "assets/images/home-bg.png",
            scaleType: BoxFit.cover,
          ),
          UIProvider<LoginPageViewModel>(
            viewModel: LoginPageViewModel(),
            child: (model) {
              return Scaffold(
                backgroundColor: Colors.transparent,
                body: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SafeArea(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [Padding(
                          padding: EdgeInsets.all(24.0),
                          child: LanguageToggle(),
                        )],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(24.0),
                        child: LoginFormPanel(),
                      ),
                    ),
                    VersionPanel(),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class LoginFormPanel extends StatelessWidget {
  const LoginFormPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<LoginPageViewModel>(
      child: (model) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UIText.text(
              text: context.string(Label.login_text_title),
              textStyle: context.textStyle.regular.copyWith(color: context.color.onPrimary),
            ),
            const SizedBox(height: 24.0),
            UIText.text(
              text: context.string(Label.login_text_description),
              textStyle: context.textStyle.regular.copyWith(color: context.color.onPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24.0),
            UITextField.general(
              hint: context.string(Label.login_hint_text_username),
              hintTextStyle: context.textStyle.hint,
              backgroundColor: context.color.surface,
              controller: model.usernameCtrl,
              prefixWidget: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 16.0),
                  Icon(Icons.account_circle, size: 24.0),
                  const SizedBox(width: 16.0),
                ],
              ),
              contentPadding: const EdgeInsets.all(16),
              enabledInputBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              focusedInputBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            const SizedBox(height: 16.0),
            UITextField.password(
              hint: context.string(Label.login_hint_text_password),
              hintTextStyle: context.textStyle.hint,
              backgroundColor: context.color.surface,
              controller: model.passwordCtrl,
              prefixWidget: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 16.0),
                  Icon(Icons.password, size: 24.0),
                  const SizedBox(width: 16.0),
                ],
              ),
              contentPadding: const EdgeInsets.all(16),
              enabledInputBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              focusedInputBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            const SizedBox(height: 48.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: CustomButton(
                name: context.string(Label.login_button_login),
                onTap: () async {
                  bool success = await model.login();
                  if (success) {
                    utils.navigation.goNamed(context, name: PageName.dashboard.name);
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class LoginPageViewModel extends ViewModel {
  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  Future<bool> login() async {
    try {
      isBusy(true);
      bool success = await await services.authenticate.login(usernameCtrl.text, passwordCtrl.text);
      isBusy(false);
      return success;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return false;
  }
}
