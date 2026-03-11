import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/keyboard.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/model/driver.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/customer_credit_list_page.dart';
import 'package:ice/presentation%20/page/task_transfer_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';

class TaskTransferSelectDriverPage extends StatelessWidget {
  const TaskTransferSelectDriverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<TaskTransferViewModel>(
      onBindReady: (model) {
        model.refreshDrivers();
      },
      child: (model) {
        return Scaffold(
          body: Column(
            children: [
              AppBarPanel(title: utils.environment.isOneOfTheApp([AppType.atube]) ? context.string(Label.tasktransfer_text_selectteam) : context.string(Label.tasktransfer_text_selectdriver)),
              Expanded(
                child: ViewStatePresenter.noWrap(
                  viewState: model.drivers,
                  onError: (state) {
                    return ErrorStateWidget(state: state);
                  },
                  onData: (drivers) {
                    return DriverPanel(drivers: drivers);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class DriverPanel extends StatefulWidget {
  const DriverPanel({super.key, required this.drivers});

  final List<Driver> drivers;

  @override
  State<DriverPanel> createState() => _DriverPanelState();
}

class _DriverPanelState extends State<DriverPanel> {
  final TextEditingController searchCtrol = TextEditingController();

  List<Driver> list = [];

  @override
  void initState() {
    super.initState();
    list = widget.drivers;
    searchCtrol.addListener(onTextChanged);
  }

  @override
  void dispose() {
    searchCtrol.removeListener(onTextChanged);
    super.dispose();
  }

  void onTextChanged() {
    String text = searchCtrol.text;
    setState(() {
      list = widget.drivers.where((e) => e.name.toLowerCase().contains(text.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SearchPanel(controller: searchCtrol),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: list.map((e) => DriverItem(driver: e)).toList(),
          ),
        ),
      ],
    );
  }
}

class DriverItem extends StatelessWidget {
  final Driver driver;

  const DriverItem({super.key, required this.driver});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<TaskTransferViewModel>(
      child: (model) {
        return UIButton.transparent(
          padding: EdgeInsets.zero,
          onTap: () {
            model.selectDriver(driver);
            utils.navigation.pushNamed(context, name: PageName.task_transfer_select_customer.name);
          },
          child: Container(
            color: context.color.surface,
            padding: const EdgeInsets.all(16.0),
            width: double.infinity,
            child: UIText.text(text: driver.name),
          ),
        );
      },
    );
  }
}
