import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/assertions.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_one/app/flutter_app.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/themes/theme.dart';
import 'package:ice/themes/theme_amanjaya.dart';
import 'package:flutter_one/utils/implementation/translation_impl.dart';
import 'package:go_router/src/state.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/domain/service/authenticate.dart';
import 'package:ice/domain/service/company.dart';
import 'package:ice/domain/service/dashboard.dart';
import 'package:ice/domain/service/delivery.dart';
import 'package:ice/domain/service/impl/abice_delivery_impl.dart';
import 'package:ice/domain/service/impl/authenticate_impl.dart';
import 'package:ice/domain/service/impl/company_impl.dart';
import 'package:ice/domain/service/impl/dashboard_impl.dart';
import 'package:ice/domain/service/impl/delivery_impl.dart';
import 'package:ice/domain/service/impl/inventory_impl.dart';
import 'package:ice/domain/service/impl/language_impl.dart';
import 'package:ice/domain/service/impl/transfer_impl.dart';
import 'package:ice/domain/service/inventory.dart';
import 'package:ice/domain/service/language.dart';
import 'package:ice/domain/service/transfer.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/presentation%20/page/credit_note_page.dart';
import 'package:ice/presentation%20/page/customer_credit_paid_page.dart';
import 'package:ice/presentation%20/page/dashborad_page.dart';
import 'package:ice/presentation%20/page/end_trip_page.dart';
import 'package:ice/presentation%20/page/end_trip_summary_page.dart';
import 'package:ice/presentation%20/page/inventory_transaction_history_page.dart';
import 'package:ice/presentation%20/page/login_page.dart';
import 'package:ice/presentation%20/page/new_order_page.dart';
import 'package:ice/presentation%20/page/pdf_preview_page.dart';
import 'package:ice/presentation%20/page/pending_order_page.dart';
import 'package:ice/presentation%20/page/return_page.dart';
import 'package:ice/presentation%20/page/select_product_page.dart';
import 'package:ice/presentation%20/page/self_assign_stock_page.dart';
import 'package:ice/presentation%20/page/self_assign_stock_success_page.dart';
import 'package:ice/presentation%20/page/start_trip_page.dart';
import 'package:ice/presentation%20/page/stock_transfer_page.dart';
import 'package:ice/presentation%20/page/task_transfer_page.dart';
import 'package:ice/utils/custom_http_error_impl.dart';
import 'package:ice/utils/environment.dart';
import 'package:ice/utils/impl/environment_impl.dart';
import 'package:ice/utils/impl/location_impl.dart';
import 'package:ice/utils/location.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';
import 'package:ice/viewmodel/inventory_viewmodel.dart';
import 'package:ice/viewmodel/statistic_viewmodel.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';

import 'presentation /page/customer_info_page.dart';

class IceApp extends FlutterApp {
  @override
  String get appName => const String.fromEnvironment("APP_NAME");

  @override
  bool get hasSplashScreen => false;

  @override
  bool get isFirebaseEnabled => false;

  @override
  bool get isHttpOverride => false;

  @override
  bool get isScale => false;

  @override
  Function? get onAppInitState => null;

  @override
  Function(FlutterErrorDetails p1)? get onFlutterError => null;

  @override
  Function(Object p1, StackTrace p2)? get onPlatformError => null;

  @override
  Future<void> onRegisterServices(ServiceManager services) async {
    services.register<IAuthenticate>(() => AuthenticateImpl());
    services.register<IDashboard>(() => DashboardImpl());

    if (utils.environment.isOneOfTheApp([AppType.atube])) {
      services.register<IDelivery>(() => AbiceDeliveryImpl());
    } else {
      services.register<IDelivery>(() => DeliveryImpl());
    }
    services.register<IInventory>(() => InventoryImpl());
    services.register<ICompany>(() => CompanyImpl());
    services.register<ITransfer>(() => TransferImpl());
    services.register<ILanguage>(() => LanguageImpl());
  }

  @override
  Future<void> onRegisterUtils(UtilityManager utils) async {
    utils.register<IEnvironment>(() => EnvironmentImpl());
    utils.register<ILocation>(() => LocationImpl());

    utils.customHttpError(() => CustomHttpErrorImpl());
  }

  @override
  Future<void> onRegisterViewModels(ViewModelManager viewModels) async {
    viewModels.singleton<TripViewModel>(() => TripViewModel());
    viewModels.singleton<CreditNoteViewModel>(() => CreditNoteViewModel());
    viewModels.singleton<InventoryViewModel>(() => InventoryViewModel());
    viewModels.singleton<StatisticViewModel>(() => StatisticViewModel());
  }

  List<Locale> _supportedLocales = [];

  @override
  Future onPreTask() async {
    _supportedLocales = (await services.language.getSupportedLanguages()).map((e) => Locale(e.code)).toList();
  }

  @override
  Future onPostTask() async {}

  @override
  UIRootAppBuilder Function(Widget p1)? get rootAppBuilder => null;

  @override
  IRoutes get routes => Routes();

  @override
  List<Locale> get supportedLocale => _supportedLocales;

  @override
  List<ThemeGroup> get supportedTheme => [ThemeGroup(id: 2, dark: themeAmanjaya, light: themeAmanjaya)];

  @override
  ITranslator get translator => Translator();
}

class Translator extends ITranslator {
  @override
  Future<Map<String, String>> getTranslationByLocale(Locale locale) async {
    return services.language.getTranslationByLocale(locale);
  }

  @override
  String translate(String key, [List<String>? replace]) {
    if (key.contains("|")) {
      try {
        List<String> toTranslate = key.split("|");
        String secondLabel = super.translate(toTranslate.last, replace);
        return "${toTranslate.first}|$secondLabel";
      } catch (error) {
        return key;
      }
    } else {
      return super.translate(key, replace);
    }
  }
}

class Routes extends IAdvanceGoRoutes {
  @override
  Future<String> get initialRouteName async {
    if (await services.authenticate.isLogin()) {
      return PageName.dashboard.name;
    }
    return PageName.login.name;
  }

  @override
  bool get isLogEnabled => false;

  @override
  Map<String, FutureOr<String?> Function(BuildContext p1, GoRouterState p2)> get registerMiddleware => {};

  @override
  Map<String, RouteItem> get registerRoutes => {
        PageName.login.name: RouteItem(
          path: PageName.login.name,
          builder: (state) => const LoginPage(),
        ),
        PageName.dashboard.name: RouteItem(
          path: PageName.dashboard.name,
          builder: (state) => const DashboardPage(),
        ),
        PageName.inventory_transaction.name: RouteItem(
          path: PageName.inventory_transaction.name,
          builder: (state) => const InventoryTransactionHistoryPage(),
        ),
        PageName.trip_info.name: RouteItem(
          path: PageName.trip_info.name,
          builder: (state) => TripDetailsPage(trip: state.extra as Trip),
        ),
        PageName.new_order.name: RouteItem(
          path: PageName.new_order.name,
          builder: (state) => NewOrderPage(
            trip: state.extra as Trip,
          ),
        ),
        PageName.end_trip.name: RouteItem(
          path: PageName.end_trip.name,
          builder: (state) => EndTripPage(),
        ),
        PageName.start_trip.name: RouteItem(
          path: PageName.start_trip.name,
          builder: (state) => StartTripPage(),
        ),
        PageName.end_trip_summary.name: RouteItem(
          path: PageName.end_trip_summary.name,
          builder: (state) => EndTripSummaryPage(),
        ),
        PageName.credit_note.name: RouteItem(
          path: PageName.credit_note.name,
          builder: (state) => CreditNotePage(),
        ),
        PageName.task_transfer.name: RouteItem(
          path: PageName.task_transfer.name,
          builder: (state) => TaskTransferPage(),
        ),
        PageName.stock_transfer.name: RouteItem(
          path: PageName.stock_transfer.name,
          builder: (state) => StockTransferPage(),
        ),
        PageName.pending_order.name: RouteItem(
          path: PageName.pending_order.name,
          builder: (state) => PendingOrderPage(),
        ),
        PageName.return_stock.name: RouteItem(
          path: PageName.return_stock.name,
          builder: (state) => ReturnPage(
            trip: state.extra as Trip,
          ),
        ),
        PageName.self_assign_stock.name: RouteItem(
          path: PageName.self_assign_stock.name,
          builder: (state) => SelfAssignStockPage(),
        ),
        PageName.self_assign_stock_success.name: RouteItem(
          path: PageName.self_assign_stock_success.name,
          builder: (state) => SelfAssignStockSuccessPage(
            result: state.extra as Result<String>,
          ),
        ),
        PageName.pdf_viewer.name: RouteItem(
          path: PageName.pdf_viewer.name,
          builder: (state) => PdfPreviewPage(
            pdfData: state.extra as PdfData,
          ),
        ),
      };

  @override
  List<RouteHierarchy> get routeHierarchy => [
        RouteHierarchy(PageName.login.name, "", []),
        RouteHierarchy(PageName.dashboard.name, "", []),
        RouteHierarchy(PageName.inventory_transaction.name, "", []),
        RouteHierarchy(PageName.trip_info.name, "", []),
        RouteHierarchy(PageName.new_order.name, "", []),
        RouteHierarchy(PageName.end_trip.name, "", []),
        RouteHierarchy(PageName.start_trip.name, "", []),
        RouteHierarchy(PageName.end_trip_summary.name, "", []),
        RouteHierarchy(PageName.credit_note.name, "", []),
        RouteHierarchy(PageName.task_transfer.name, "", []),
        RouteHierarchy(PageName.stock_transfer.name, "", []),
        RouteHierarchy(PageName.pending_order.name, "", []),
        RouteHierarchy(PageName.return_stock.name, "", []),
        RouteHierarchy(PageName.self_assign_stock.name, "", []),
        RouteHierarchy(PageName.self_assign_stock_success.name, "", []),
        RouteHierarchy(PageName.pdf_viewer.name, "", []),
      ];
}

enum PageName {
  login,
  dashboard,
  inventory_transaction,
  trip_info,
  new_order,
  order_confirmation,
  select_product,
  order_success,
  order_pending,
  return_stock,
  return_select_product,
  return_summary,
  end_trip,
  select_wastage,
  end_trip_confirmation,
  start_trip,
  end_trip_summary,
  credit_note,
  customer_credit_info,
  customer_credit_invoice_list,
  customer_pay_credit,
  customer_credit_list,
  customer_credit_paid,
  customer_credit_invoice_details,
  customer_credit_do_details,
  customer_credit_payment_details,
  convert_do,
  task_transfer,
  task_transfer_list,
  task_transfer_select_driver,
  task_transfer_select_customer,
  task_transfer_review,
  task_transfer_details,
  task_transfer_acknowledgement,
  stock_transfer,
  stock_transfer_history,
  stock_transfer_select_stock,
  stock_transfer_confirmation,
  stock_transfer_details,
  stock_transfer_acknowledgement,
  pending_order,
  self_assign_stock,
  self_assign_stock_success,
  pdf_viewer,
}
