import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/company_list.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/delivery_order.dart';
import 'package:ice/domain/model/invoice.dart';
import 'package:ice/domain/model/payment.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/extension/service_extension.dart';

class CreditNoteProvider extends StatelessWidget {
  const CreditNoteProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return UIProvider<CreditNoteViewModel>(
      onBindReady: (model) {
        model.getCompanies();
      },
      child: (model) {
        return child;
      },
    );
  }
}

class CreditNoteScope extends StatelessWidget {
  final Widget Function(CreditNoteViewModel) child;
  final Function(CreditNoteViewModel)? onBindReady;

  const CreditNoteScope({super.key, required this.child, this.onBindReady});

  @override
  Widget build(BuildContext context) {
    return UIProvider<CreditNoteViewModel>(
      onBindReady: onBindReady,
      child: (model) {
        return child(model);
      },
    );
  }
}

class CreditNoteViewModel extends ViewModel {
  final PersistentViewState<CompanyList> companies = PersistentViewState();

  final ViewState<Company> selectedCompany = ViewState();

  final ViewState<List<CompanyTransaction>> companyTransactionList = ViewState();

  final ViewState<Invoice> invoice = ViewState();

  final ViewState<Payment> payment = ViewState();
  final ViewState<DeliveryOrder> deliveryOrder = ViewState();

  CreditNoteViewModel() {
    companies.setup(fetchData: () => services.company.getListOfCompany());
  }

  Future<void> getCompanies() async {
    await companies.getData();
  }

  Future<void> refreshCompanies() async {
    await companies.refresh();
  }

  Future<void> getCompanyDetails() async {
    try {
                    print('onData company: ${selectedCompany.data?.id?? ""}');

      companyTransactionList.onBusy();
      companyTransactionList.onEmpty();
      Company company = await services.company.getCompanyById(selectedCompany.data?.id ?? "");
      if (company.sortedTransactions.isEmpty) {
        companyTransactionList.onEmpty();
      } else {
        companyTransactionList.onData(company.sortedTransactions);
      }
    } catch (error) {
      companyTransactionList.onError(exception: error);
    }
  }

  Future<void> selectCompany(Company company) async {
    selectedCompany.onData(company);
     await getCompanyDetails();
  }

  Future<void> getInvoiceById(String id) async {
    try {
      invoice.onBusy();
      invoice.onData(await services.company.getCompanyInvoiceById(selectedCompany.data?.id ?? "", id));
    } catch (error) {
      invoice.onError(exception: error);
    }
  }

  Future<void> getPaymentById(String id) async {
    try {
      payment.onBusy();
      payment.onData(await services.company.getCompanyPaymentById(selectedCompany.data?.id ?? "", id));
    } catch (error) {
      payment.onError(exception: error);
    }
  }

  Future<void> getDeliveryOrderById(String id) async {
    try {
      deliveryOrder.onBusy();
      deliveryOrder.onData(await services.company.getCompanyDeliveryOrderById(selectedCompany.data?.id ?? "", id));
    } catch (error) {
      deliveryOrder.onError(exception: error);
    }
  }

  Future<Result<PaymentResult>> payCredit(Company company, Decimal credit, PaymentMethod? paymentMethod, String chequeNo, {List<String>? selectedInvoices}) async {
    try {
      if (paymentMethod == null) {
        throw BadRequestException(message: "Please select payment type before submit.");
      }
      isBusy(true);
      Result<PaymentResult> result = await services.company.companyPayCredit(
        company, 
        credit, 
        paymentMethod, 
        chequeNo, 
        "", 
        selectedInvoices: selectedInvoices
      );
      isBusy(false);
      refreshCompanies();
      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }
    return Result.error("", null);
  }

  Future<void> clearCache() async {
    companies.onEmpty();
    selectedCompany.onEmpty();
    companyTransactionList.onEmpty();
    invoice.onEmpty();
    payment.onEmpty();
  }
}
