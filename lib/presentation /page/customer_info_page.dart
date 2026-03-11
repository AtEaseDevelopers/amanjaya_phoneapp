import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/extension/viewmodel_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';

class TripDetailsPage extends StatelessWidget {
  const TripDetailsPage({super.key, required this.trip});

  final Trip trip;

  Trip get _latestTrip {
    return viewModels.trip.trips.data?.trips.where((e) => e.id == trip.id).firstOrNull ??
        trip;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.customerinfo_text_title)),
          Expanded(
            child: CustomerForm(
              trip: trip,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    name: context.string(Label.customerinfo_button_neworder),
                    onTap: () {
                      utils.navigation.pushNamed(
                        context,
                        name: PageName.new_order.name,
                        arguments: _latestTrip,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: CustomButton(
                    name: context.string(Label.customerinfo_button_returnstock),
                    onTap: () {
                      utils.navigation.pushNamed(
                        context,
                        name: PageName.return_stock.name,
                        arguments: _latestTrip,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomerForm extends StatelessWidget {
  const CustomerForm({super.key, required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    return CustomerInfoPanel(
      company: trip.company,
      tripStatus: trip.status,
    );
  }
}

class CustomerInfoPanel extends StatelessWidget {
  const CustomerInfoPanel({super.key, required this.company, this.tripStatus});

  final Company company;
  final TripStatus? tripStatus;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.0),
      children: [
        UIImageView.asset(
          width: 86.0,
          height: 86.0,
          assetPath: "assets/images/user.png",
        ),
        const SizedBox(height: 12.0),
        UIText.text(
          text: company.name,
          textAlign: TextAlign.center,
          textStyle: context.textStyle.bold.copyWith(fontSize: 20.0),
        ),
        const SizedBox(height: 16.0),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 36.0),
          decoration: BoxDecoration(color: context.color.surface, borderRadius: BorderRadius.circular(12.0)),
          child: Column(
            children: [
              Item(assets: "assets/images/id.png", value: company.code),
              Item(assets: "assets/images/map.png", value: company.address),
              Item(assets: "assets/images/phone.png", value: company.telNo),
              Item(assets: "assets/images/note.png", value: company.credit.toString()),
              if (tripStatus != null) TripStatusIndicator(status: tripStatus!),
            ],
          ),
        ),
      ],
    );
  }
}

class TripStatusIndicator extends StatelessWidget {
  final TripStatus status;

  const TripStatusIndicator({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIImageView.asset(
            width: 24.0,
            height: 24.0,
            assetPath: "assets/images/delivery-status.png",
          ),
          const SizedBox(width: 12.0),
          UIText.text(
            text: status.name,
            textStyle: context.textStyle.regular.copyWith(color: status.color),
          ),
        ],
      ),
    );
  }
}

class Item extends StatelessWidget {
  const Item({super.key, required this.assets, required this.value});

  final String assets;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIImageView.asset(
            width: 24.0,
            height: 24.0,
            assetPath: assets,
          ),
          const SizedBox(width: 12.0),
          Expanded(child: UIText.text(text: value)),
        ],
      ),
    );
  }
}
