import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/keyboard.dart';
import 'package:flutter_one/ui/widget/progress_bar.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/enum/status.dart';
import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';
import 'package:ice/presentation%20/widget/status_indicator.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';

class DeliverScreen extends StatelessWidget {
  const DeliverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TripScope(
      onBindReady: (model) {
        model.checkIsTripStarted();
      },
      child: (model) {
        return Column(
          children: [
            AppBarPanel(
              hasBack: false,
              title: utils.dateTime.format(format: "dd MMM yyyy (EEE)", dateTime: DateTime.now()) ?? "",
            ),
            Expanded(
              child: ViewStatePresenter.noWrap(
                viewState: model.isTripStarted,
                onError: (state) {
                  return ErrorStateWidget(state: state);
                },
                onData: (isTripStarted) {
                  if (isTripStarted) {
                    return TripStartedPanel();
                  } else {
                    return PendingTripStartPanel();
                  }
                },
              ),
            ),
          ],
        );
        ;
      },
    );
  }
}

class PendingTripStartPanel extends StatelessWidget {
  const PendingTripStartPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return TripScope(
      child: (model) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UIImageView.asset(
                      width: 200.0,
                      assetPath: "assets/images/truck.png",
                    ),
                    const SizedBox(height: 12.0),
                    UIText.text(
                      text: context.string(Label.trippanel_text_description),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomButton(
                  name: context.string(Label.trippanel_button_starttrip),
                  onTap: () async {
                    await utils.navigation.pushNamed(context, name: PageName.start_trip.name);
                    model.checkIsTripStarted();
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

class TripStartedPanel extends StatelessWidget {
  const TripStartedPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Expanded(
            child: TripPanel(),
          ),
          const SizedBox(height: 16.0),
          CustomButton(
            name: context.string(Label.trippanel_button_endtrip),
            onTap: () {
              utils.navigation.pushNamed(context, name: PageName.end_trip.name);
            },
          ),
        ],
      ),
    );
  }
}

class HeaderPanel extends StatelessWidget {
  const HeaderPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBarPanel(
      hasBack: false,
      title: utils.dateTime.format(format: "dd MMM yyyy (EEE)", dateTime: DateTime.now()) ?? "",
    );
  }
}

class SearchPanel extends StatelessWidget {
  const SearchPanel({super.key, required this.controller, required this.onTextChanged});

  final TextEditingController controller;
  final Function(String) onTextChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: UITextField.general(
        controller: controller,
        onChanged: (text) {
          onTextChanged(text);
        },
        enabledInputBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: Colors.transparent)),
        focusedInputBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: context.color.primary)),
        backgroundColor: context.color.surface,
        contentPadding: const EdgeInsets.all(16.0),
        prefixWidget: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Icon(Icons.search),
        ),
        hint: context.string(Label.trippanel_hint_text_search),
        hintTextStyle: context.textStyle.light,
      ),
    );
  }
}

class ProgressPanel extends StatelessWidget {
  const ProgressPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return TripScope(
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.trips,
          onEmpty: (state) {
            return Container();
          },
          onBusy: (state) {
            return Container();
          },
          onError: (state) {
            return Container();
          },
          onData: (tripList) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                UIText.text(text: "${Decimal.value(tripList.progress * 100, decimal: 0)}%"),
                const SizedBox(height: 4.0),
                UIProgressBar.value(
                  progress: tripList.progress,
                  backgroundColor: context.color.primary.withAlpha(100),
                  height: 6.0,
                  borderRadius: BorderRadius.circular(6.0),
                ),
                const SizedBox(height: 16.0),
              ],
            );
          },
        );
      },
    );
  }
}

class TripPanel extends StatelessWidget {
  const TripPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return TripScope(
      onBindReady: (model) {
        model.refreshTrips();
      },
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.trips,
          onError: (state) {
            return ErrorStateWidget(state: state);
          },
          onEmpty: (state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                EmptyBoxLogo(),
              ],
            );
          },
          onData: (tripList) {
            return TripSearchPanel(
              tripList: tripList,
            );
          },
        );
      },
    );
  }
}

class TripSearchPanel extends StatefulWidget {
  const TripSearchPanel({super.key, required this.tripList});

  final TripList tripList;

  @override
  State<TripSearchPanel> createState() => _TripSearchPanelState();
}

class _TripSearchPanelState extends State<TripSearchPanel> {
  List<Trip> list = [];

  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void didUpdateWidget(covariant TripSearchPanel oldWidget) {
    if (widget.tripList != oldWidget.tripList) {
      onTextChanged(_searchCtrl.text);
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    list = widget.tripList.trips;
  }

  void onTextChanged(String text) {
    setState(() {
      list = widget.tripList.trips.where((e) => e.company.name.toLowerCase().contains(text.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return TripScope(
      child: (model) {
        return Column(
          children: [
            SearchPanel(
              controller: _searchCtrl,
              onTextChanged: (text) {
                onTextChanged(text);
              },
            ),
            ProgressPanel(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await model.refreshTrips();
                },
                child: ListView.separated(
                  padding: const EdgeInsets.only(top: 16.0, bottom: 96.0),
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 16.0);
                  },
                  itemBuilder: (context, index) {
                    return TripItem(trip: list.elementAt(index));
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class TripItem extends StatelessWidget {
  const TripItem({super.key, required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    return UIButton.transparent(
      padding: EdgeInsets.zero,
      onTap: () {
        utils.navigation.pushNamed(context, name: PageName.trip_info.name, arguments: trip);
      },
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: trip.isTransfer ? context.color.primary.withAlpha(30) : context.color.surface,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText.text(
                    text: trip.company.code,
                    textStyle: context.textStyle.regular.copyWith(fontSize: 14.0),
                  ),
                  const SizedBox(height: 6.0),
                  UIText.text(
                    text: trip.company.name,
                  ),
                  const SizedBox(height: 6.0),
                  if(!utils.strings.isNullOrEmpty(trip.company.telNo))
                    UIText.text(
                      text: trip.company.telNo,
                      textStyle: context.textStyle.regular.copyWith(fontSize: 14.0),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16.0),
            StatusIndicator(status: trip.status),
          ],
        ),
      ),
    );
  }
}
