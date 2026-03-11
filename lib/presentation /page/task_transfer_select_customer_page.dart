import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/keyboard.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/customer_credit_list_page.dart';
import 'package:ice/presentation%20/page/customer_info_page.dart';
import 'package:ice/presentation%20/page/task_transfer_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/status_indicator.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';

class TaskTransferSelectCustomerPage extends StatelessWidget {
  const TaskTransferSelectCustomerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.tasktransfer_text_selectcustomer)),
          Expanded(
            child: CustomerPanel(),
          ),
        ],
      ),
    );
  }
}

class CustomerPanel extends StatelessWidget {
  const CustomerPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return TripScope(
      onBindReady: (model) {
        model.refreshTrips();
      },
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.trips,
          onData: (trips) {
            return Stack(
              children: [
                FilteredCustomerPanel(
                  tripList: trips,
                ),
                Positioned(
                  bottom: 0.0,
                  left: 0.0,
                  right: 0.0,
                  child: ActionButton(),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class FilteredCustomerPanel extends StatefulWidget {
  const FilteredCustomerPanel({super.key, required this.tripList});

  final TripList tripList;

  @override
  State<FilteredCustomerPanel> createState() => _FilteredCustomerPanelState();
}

class _FilteredCustomerPanelState extends State<FilteredCustomerPanel> {
  final TextEditingController controller = TextEditingController();

  List<Trip> trips = [];

  @override
  void initState() {
    super.initState();
    trips = widget.tripList.trips;
    controller.addListener(onTextChanged);
  }

  @override
  void dispose() {
    controller.removeListener(onTextChanged);
    super.dispose();
  }

  void onTextChanged() {
    String text = controller.text;
    setState(() {
      trips = widget.tripList.trips.where((e) => e.company.name.toLowerCase().contains(text.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SearchPanel(controller: controller),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 86.0),
            itemBuilder: (BuildContext context, int index) {
              return CustomerItem(trip: trips.elementAt(index));
            },
            separatorBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                width: double.infinity,
                height: 1.0,
                color: context.color.divider,
              );
            },
            itemCount: trips.length,
          ),
        ),
      ],
    );
  }
}

class CustomerItem extends StatelessWidget {
  final Trip trip;

  const CustomerItem({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<TaskTransferViewModel>(
      builder: (context, model) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: trip.status == TripStatus.completed ? 18.0 : 8.0),
          color: context.color.surface,
          child: Row(
            children: [
              Expanded(
                child: UIText.text(text: trip.company.name),
              ),
              const SizedBox(width: 12.0),
              if (trip.status == TripStatus.completed) StatusIndicator(status: trip.status),
              if (trip.status != TripStatus.completed)
                Checkbox(
                  value: model.isTripSelected(trip),
                  onChanged: (flag) {
                    if (flag == true) {
                      model.selectTrip(trip);
                    } else {
                      model.unselectTrip(trip);
                    }
                  },
                ),
            ],
          ),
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
      padding: const EdgeInsets.all(16.0),
      child: BottomSafeArea(
        child: CustomButton(
          name: context.string(Label.tasktransfer_button_tasktransfer),
          onTap: () {
            utils.navigation.pushNamed(context, name: PageName.task_transfer_review.name);
          },
        ),
      ),
    );
  }
}
