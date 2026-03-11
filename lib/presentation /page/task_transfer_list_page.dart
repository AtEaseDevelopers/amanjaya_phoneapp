import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/task_transfer_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';

class TaskTransferListPage extends StatelessWidget {
  const TaskTransferListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.tasktransfer_text_title)),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                TripPanel(),
                Positioned(
                  left: 16.0,
                  right: 16.0,
                  bottom: 16.0,
                  child: ActionButton(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TripPanel extends StatelessWidget {
  const TripPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<TaskTransferViewModel>(
      onBindReady: (model) {
        model.refreshTaskTransferList();
      },
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.transferredTripList,
          onError: (state) {
            return ErrorStateWidget(state: state);
          },
          onData: (trips) {
            return RefreshIndicator(
              onRefresh: () async {
                await model.refreshTaskTransferList();
              },
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 86.0),
                children: trips
                    .map(
                      (e) => UIButton.transparent(
                        padding: EdgeInsets.zero,
                        onTap: () {
                          utils.navigation.pushNamed(context, name: PageName.task_transfer_details.name, arguments: e);
                        },
                        child: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 16.0),
                          decoration: BoxDecoration(
                            color: context.color.surface,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText.text(
                                text: e.trip.company.code,
                                textStyle: context.textStyle.regular.copyWith(fontSize: 14.0),
                              ),
                              const SizedBox(height: 4.0),
                              UIText.text(text: e.trip.company.name),
                              const SizedBox(height: 4.0),
                              UIText.text(
                                text: e.trip.company.telNo,
                                textStyle: context.textStyle.regular.copyWith(fontSize: 14.0),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            );
          },
        );
      },
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      child: BottomSafeArea(
        child: CustomButton(
          onTap: () {
            utils.navigation.pushNamed(context, name: PageName.task_transfer_select_driver.name);
          },
          name: context.string(Label.tasktransfer_button_transfertask),
        ),
      ),
    );
  }
}
