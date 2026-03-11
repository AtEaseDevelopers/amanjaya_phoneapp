import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_one/app/router_scope.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:go_router/src/state.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/page/customer_credit_do_details_page.dart';
import 'package:ice/presentation%20/page/customer_credit_info_page.dart';
import 'package:ice/presentation%20/page/customer_credit_invoice_detais_page.dart';
import 'package:ice/presentation%20/page/customer_credit_invoice_list_page.dart';
import 'package:ice/presentation%20/page/customer_credit_list_page.dart';
import 'package:ice/presentation%20/page/customer_credit_paid_page.dart';
import 'package:ice/presentation%20/page/customer_credit_payment_details_page.dart';
import 'package:ice/presentation%20/page/customer_pay_credit_page.dart';
import 'package:ice/presentation%20/page/convert_do_page.dart';
import 'package:ice/presentation%20/widget/back_interceptor_router.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';

class CreditNotePage extends StatelessWidget {
  const CreditNotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackInterceptorRouter(
        routes: () => CreditNoteRoutes(),
      ),
    );
  }
}

class CreditNoteRoutes extends IAdvanceGoRoutes {
  @override
  Future<String> get initialRouteName async => PageName.customer_credit_list.name;

  @override
  bool get isLogEnabled => false;

  @override
  Map<String, FutureOr<String?> Function(BuildContext p1, GoRouterState p2)> get registerMiddleware => {};

  @override
  Map<String, RouteItem> get registerRoutes => {
        PageName.customer_credit_list.name: RouteItem(
          path: PageName.customer_credit_list.name,
          builder: (state) => CustomerCreditListPage(),
        ),
        PageName.customer_credit_info.name: RouteItem(
          path: PageName.customer_credit_info.name,
          builder: (state) => CustomerCreditInfoPage(),
        ),
        PageName.customer_pay_credit.name: RouteItem(
          path: PageName.customer_pay_credit.name,
          builder: (state) => CustomerPayCreditPage(
            company: state.extra as Company,
          ),
        ),
        PageName.customer_credit_invoice_list.name: RouteItem(
          path: PageName.customer_credit_invoice_list.name,
          builder: (state) => CustomerCreditInvoiceListPage(),
        ),
        PageName.customer_credit_paid.name: RouteItem(
          path: PageName.customer_credit_paid.name,
          builder: (state) => CustomerCreditPaidPage(
            result: state.extra as Result<PaymentResult>,
          ),
        ),
        PageName.customer_credit_invoice_details.name: RouteItem(
          path: PageName.customer_credit_invoice_details.name,
          builder: (state) => CustomerCreditInvoiceDetailsPage(invoiceId: state.extra as String),
        ),
        PageName.customer_credit_payment_details.name: RouteItem(
          path: PageName.customer_credit_payment_details.name,
          builder: (state) => CustomerCreditPaymentDetailsPage(paymentId: state.extra as String),
        ),
        PageName.customer_credit_do_details.name: RouteItem(
          path: PageName.customer_credit_do_details.name,
          builder: (state) => CustomerCreditDoDetailsPage(orderId: state.extra as String),
        ),
        PageName.convert_do.name: RouteItem(
          path: PageName.convert_do.name,
          builder: (state) => ConvertDoPage(
            company: state.extra as Company,
          ),
        ),
      };

  @override
  // TODO: implement routeHierarchy
  List<RouteHierarchy> get routeHierarchy => [
        RouteHierarchy(PageName.customer_credit_list.name, "", []),
        RouteHierarchy(PageName.customer_pay_credit.name, "", []),
        RouteHierarchy(PageName.customer_credit_invoice_list.name, "", []),
        RouteHierarchy(PageName.customer_credit_info.name, "", []),
        RouteHierarchy(PageName.customer_credit_paid.name, "", []),
        RouteHierarchy(PageName.customer_credit_invoice_details.name, "", []),
        RouteHierarchy(PageName.customer_credit_payment_details.name, "", []),
        RouteHierarchy(PageName.customer_credit_do_details.name, "", []),
        RouteHierarchy(PageName.convert_do.name, "", []),
      ];
}

// customer_credit_info,
// customer_credit_invoice_list,
// customer_pay_credit,
// customer_credit_list,
