import 'package:flutter/material.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/delivery_order.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/viewmodel/convert_do_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:flutter_one/dependency/utility_manager.dart';

class ConvertDoPage extends StatelessWidget {
  final Company company;
  const ConvertDoPage({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ConvertDoViewModel(company)..fetchUnsyncedDOs(),
      child: Scaffold(
        body: Column(
          children: [
            AppBarPanel(title: 'Convert DO'),
            Expanded(child: _DOList()),
            _ConvertButton(),
          ],
        ),
      ),
    );
  }
}

class _DOList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ConvertDoViewModel>(context);
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (viewModel.dos.isEmpty) {
      return const Center(child: Text('No unsynced DOs found.'));
    }
    return ListView.builder(
      itemCount: viewModel.dos.length,
      itemBuilder: (context, index) {
        final doItem = viewModel.dos[index];
        return CheckboxListTile(
          title:
              Text(doItem.doNo, style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(
            'RM ${doItem.totalAmount.toString()}                 ${utils.dateTime.format(format: "dd-MM-yyyy", dateTime: doItem.issueOn)}',
          ),
          value: viewModel.selected[doItem.id] ?? false,
          onChanged: (val) =>
              viewModel.toggleSelection(doItem.id, val ?? false),
        );
      },
    );
  }
}

class _ConvertButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ConvertDoViewModel>(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      color: Theme.of(context).colorScheme.surface,
      child: BottomSafeArea(
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: (viewModel.canConvert && !viewModel.isConverting)
                ? () async {
                    await viewModel.fetchPaymentMethods();
                    if (viewModel.paymentMethods.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('No payment methods available.')));
                      return;
                    }

                    final paymentMethod =
                        await showModalBottomSheet<PaymentMethod>(
                      context: context,
                      builder: (context) => _PaymentMethodSheet(
                          methods: viewModel.paymentMethods),
                    );

                    if (paymentMethod == null) {
                      return;
                    }

                    String? error = await viewModel.convertSelectedDOs(
                        context, paymentMethod);
                    if (error != null) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Error'),
                          content: Text(error),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                      );
                    }
                  }
                : null,
            child: viewModel.isConverting
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text('Convert Selected DOs'),
          ),
        ),
      ),
    );
  }
}

class _PaymentMethodSheet extends StatelessWidget {
  final List<PaymentMethod> methods;
  const _PaymentMethodSheet({required this.methods});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16.0),
            child: Text(
              'Select Payment Method',
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            ),
          ),
          ...methods.map(
            (method) => ListTile(
              leading: Icon(method.icon),
              title: Text(method.name),
              onTap: () => Navigator.of(context).pop(method),
            ),
          ),
          const SizedBox(height: 8.0),
        ],
      ),
    );
  }
}
