import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/utils/implementation/translation_impl.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/model/trip_summary.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';
import 'package:ice/viewmodel/statistic_viewmodel.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

class EndTripSummaryPage extends StatefulWidget {
  const EndTripSummaryPage({super.key});

  @override
  State<EndTripSummaryPage> createState() => _EndTripSummaryPageState();
}

class _EndTripSummaryPageState extends State<EndTripSummaryPage> {
  ScreenshotController controller = ScreenshotController();
  GlobalKey _listViewKey = GlobalKey();

  String _formattedTodayDate() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final month = now.month.toString().padLeft(2, '0');
    return "$day/$month/${now.year}";
  }

  Widget _buildDateHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: UIText.text(
          text: "Date: ${_formattedTodayDate()}",
          textStyle: context.textStyle.regular.copyWith(fontSize: 16.0),
        ),
      ),
    );
  }

  Widget myScreenshotWidget(TripSummary summary) {
    return TranslationScope(
      child: (supported, current) => Builder(
        builder: (context) {
          return Container(
            width: utils.screen.screenWidth,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: context.color.background,
            ),

            ///
            /// Note: Do not use Scrolling widget, instead place your children in Column.
            ///
            /// Do not use widgets like 'Expanded','Flexible',or 'Spacer'
            ///
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDateHeader(context),
                SalePanel(
                  summary: summary,
                ),
                const SizedBox(height: 20.0),
                ProductPanel(
                  summary: summary,
                ),
                TongPanel(
                  summary: summary,
                ),
                const SizedBox(height: 20.0),
                WastagePanel(
                  summary: summary,
                ),
                const SizedBox(height: 20.0),
                TripInfoPanel(
                  summary: summary,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StatisticScope(
      onBindReady: (model) {
        model.refreshTripSummary();
      },
      child: (model) {
        return Scaffold(
          body: Column(
            children: [
              AppBarPanel(title: context.string(Label.endtrip_text_title)),
              Expanded(
                child: ViewStatePresenter.noWrap(
                  viewState: model.tripSummary,
                  onError: (state) {
                    return ErrorStateWidget(state: state);
                  },
                  onData: (tripSummary) {
                    return Column(
                      children: [
                        Expanded(
                          child: Container(
                            color: context.color.background,
                            child: ListView(
                              padding: const EdgeInsets.all(16.0),
                              children: [
                                _buildDateHeader(context),
                                SalePanel(
                                  summary: tripSummary,
                                ),
                                const SizedBox(height: 20.0),
                                ProductPanel(
                                  summary: tripSummary,
                                ),
                                const SizedBox(height: 20.0),
                                TongPanel(
                                  summary: tripSummary,
                                ),
                                const SizedBox(height: 20.0),
                                WastagePanel(
                                  summary: tripSummary,
                                ),
                                const SizedBox(height: 20.0),
                                TripInfoPanel(
                                  summary: tripSummary,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: CustomButton(
                            name: context.string(Label.endtrip_button_share),
                            onTap: () async {
                              Uint8List image = await controller.captureFromLongWidget(
                                InheritedTheme.captureAll(
                                  context,
                                  UIProvider<StatisticViewModel>(
                                    child: (model) {
                                      return Material(
                                        child: MediaQuery(
                                          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                                          child: myScreenshotWidget(tripSummary),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                delay: Duration(milliseconds: 500),
                                context: context,
                              );

                              File? file = await utils.files.createCachedFile(fileName: "${DateTime.now()}.jpg");
                              await utils.files.writeBytes(file: file, toWrite: image);
                              if (file != null) {
                                Share.shareXFiles([XFile(file.path)]);
                              }
                            },
                          ),
                        )
                      ],
                    );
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

class SalePanel extends StatelessWidget {
  const SalePanel({super.key, required this.summary});

  final TripSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.color.surface,
        borderRadius: BorderRadius.circular(8.0),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_totalsales), value: "RM ${summary.sales}")),
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_cashcollected), value: "RM ${summary.cash}")),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_creditnote), value: "RM ${summary.credit}")),
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_totalproductsold), value: "${summary.totalProductSold}")),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_tng), value: "RM ${summary.ewallet}")),
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_bankin), value: "RM ${summary.bankIn}")),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_creditdeducted), value: "RM ${summary.creditDeducted}")),
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_payfororder), value: "RM ${summary.paidForOrder}")),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_returns), value: "RM ${summary.returnsAmount}")),
            ],
          ),
          const SizedBox(height: 16.0),
          
          
        ],
      ),
    );
  }
}

class ProductPanel extends StatelessWidget {
  const ProductPanel({super.key, required this.summary});

  final TripSummary summary;

  @override
  Widget build(BuildContext context) {
    if (summary.inventorySold.isEmpty) {
      return Container();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          child: UIText.text(text: context.string(Label.endtrip_text_product), textStyle: context.textStyle.regular.copyWith(fontSize: 18.0, color: context.color.primary)),
        ),
        const SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            color: context.color.surface,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: context.color.primary),
                      ),
                      padding: const EdgeInsets.all(4.0),
                      child: UIText.text(text: "${summary.inventorySold.elementAt(index).unit}x"),
                    ),
                    const SizedBox(width: 6.0),
                    UIText.text(text: summary.inventorySold.elementAt(index).name),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return Container(
                height: 1.0,
                width: double.infinity,
                color: context.color.border.withAlpha(50),
              );
            },
            itemCount: summary.inventorySold.length,
          ),
        ),
      ],
    );
  }
}

class TongPanel extends StatelessWidget {
  const TongPanel({super.key, required this.summary});

  final TripSummary summary;

  @override
  Widget build(BuildContext context) {
    if (summary.tongList.isEmpty) {
      return Container();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          child: UIText.text(text: "Tong", textStyle: context.textStyle.regular.copyWith(fontSize: 18.0, color: context.color.primary)),
        ),
        const SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            color: context.color.surface,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: context.color.primary),
                      ),
                      padding: const EdgeInsets.all(4.0),
                      child: UIText.text(text: "${summary.tongList.elementAt(index).unit}x"),
                    ),
                    const SizedBox(width: 6.0),
                    UIText.text(text: summary.tongList.elementAt(index).name),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return Container(
                height: 1.0,
                width: double.infinity,
                color: context.color.border.withAlpha(50),
              );
            },
            itemCount: summary.tongList.length,
          ),
        ),
      ],
    );
  }
}


class WastagePanel extends StatelessWidget {
  const WastagePanel({super.key, required this.summary});

  final TripSummary summary;

  @override
  Widget build(BuildContext context) {
    if (summary.wastageList.isEmpty) {
      return Container();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          child: UIText.text(text: context.string(Label.endtrip_text_wastage), textStyle: context.textStyle.regular.copyWith(fontSize: 18.0, color: context.color.primary)),
        ),
        const SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            color: context.color.surface,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: UIText.text(text: summary.wastageList.elementAt(index).name),
                    ),
                    const SizedBox(width: 16.0),
                    UIText.text(text: "${summary.wastageList.elementAt(index).unit}"),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return Container(
                height: 1.0,
                width: double.infinity,
                color: context.color.border.withAlpha(50),
              );
            },
            itemCount: summary.wastageList.length,
          ),
        ),
      ],
    );
  }
}

class TripInfoPanel extends StatelessWidget {
  const TripInfoPanel({super.key, required this.summary});

  final TripSummary summary;

  @override
  Widget build(BuildContext context) {
    if (summary.tripInfo.isEmpty) {
      return Container();
    }

    if (utils.environment.isOneOfTheApp([AppType.atube])) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16.0),
            child: UIText.text(text: context.string(Label.endtrip_text_tripinfo), textStyle: context.textStyle.regular.copyWith(fontSize: 18.0, color: context.color.primary)),
          ),
          const SizedBox(height: 8.0),
          ...summary.tripInfo.map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 16.0),
              decoration: BoxDecoration(
                color: context.color.surface,
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_team), value: e.driver)),
                      Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_lorryno), value: e.lorryNo)),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_kelindan), value: e.kelindan)),
                      Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_driver), value: e.team)),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          child: UIText.text(text: context.string(Label.endtrip_text_tripinfo), textStyle: context.textStyle.regular.copyWith(fontSize: 18.0, color: context.color.primary)),
        ),
        const SizedBox(height: 8.0),
        ...summary.tripInfo.map(
          (e) => Container(
            margin: const EdgeInsets.only(bottom: 16.0),
            decoration: BoxDecoration(
              color: context.color.surface,
              borderRadius: BorderRadius.circular(8.0),
            ),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_driver), value: e.driver)),
                    Expanded(child: LabelValuePanel(label: context.string(Label.endtrip_text_kelindan), value: e.kelindan)),
                  ],
                ),
                const SizedBox(height: 16.0),
                Row(
                  children: [
                    LabelValuePanel(label: context.string(Label.endtrip_text_lorryno), value: e.lorryNo),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class LabelValuePanel extends StatelessWidget {
  const LabelValuePanel({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText.text(
          text: label,
          textStyle: context.textStyle.regular.copyWith(color: Colors.blue),
        ),
        const SizedBox(height: 4.0),
        UIText.text(text: value),
      ],
    );
  }
}
