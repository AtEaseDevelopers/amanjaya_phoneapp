import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:flutter_one/utils/implementation/http_error_impl.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/home_screen.dart';

class CustomHttpErrorImpl extends HttpErrorImpl {
  bool isLogoutDialogPrompt = false;

  @override
  void handleUnauthorised(UnAuthException e) {
    if (isLogoutDialogPrompt) return;

    isLogoutDialogPrompt = true;
    utils.dialog.showDialogWithChild(
      child: UIProvider<ProfileViewModel>(
        viewModel: ProfileViewModel(),
        child: (model) {
          return UIDialog.singleButton(
            message: utils.translation.string(Label.error_sessionexpired_dialog_text_message),
            action: utils.translation.string(Label.error_sessionexpired_dialog_button_action),
            onAction: () async {
              isLogoutDialogPrompt = false;
              await model.logout();
              router.goNamed(name: PageName.login.name);
            },
          );
        },
      ),
    );
  }

  @override
  void handleConnectionTimeout(ConnectionTimeoutException e) {
    showErrorDialog(message: utils.translation.string(Label.error_connectiontimeout_text));
  }

  @override
  void handleNoConnection(NoConnectionException e) {
    showErrorDialog(message: utils.translation.string(Label.error_noconnection_text));
  }
}
