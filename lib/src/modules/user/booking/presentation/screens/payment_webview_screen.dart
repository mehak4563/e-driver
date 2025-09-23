// lib/features/payment/presentation/payment_webview_screen.dart
import 'package:edriver_updated/src/modules/user/booking/domain/entities/payment_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/controller/booking_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentWebViewScreen extends ConsumerStatefulWidget {
  final String amount;
  final String? email;
  final String? customerMobile;
  final String? customerName;
  final String? description;

  const PaymentWebViewScreen({
    super.key,
    required this.amount,
    required this.email,
    required this.customerMobile,
    this.customerName,
    this.description,
  });

  @override
  ConsumerState<PaymentWebViewScreen> createState() =>
      _PaymentWebViewScreenState();
}

class _PaymentWebViewScreenState extends ConsumerState<PaymentWebViewScreen> {
  bool _isInitialized = false;
  bool _isPaymentStarted = false;

  @override
  void initState() {
    super.initState();
    // Clear previous payment data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final paymentNotifier = ref.read(bookingProvider);
      paymentNotifier.clearPaymentData();
      _startPayment();
    });
  }

  Future<void> _startPayment() async {
    if (_isPaymentStarted) return;
    _isPaymentStarted = true;

    final paymentNotifier = ref.read(bookingProvider);

    try {
      paymentNotifier.setLoading(true);

      final paymentModel = await paymentNotifier.payment(
        PaymentEntity(
          basketId: paymentNotifier.basketId,
          txnAmt: widget.amount,
          customerEmail: widget.email,
          customerMobile: widget.customerMobile,
        ),
        amount: double.parse(widget.amount),
      );

      // Check if payment model and required data are available
      if (paymentModel.paymentUrl == null || paymentModel.formData == null) {
        throw Exception('Invalid payment response from server');
      }

      // Convert FormData object to Map for HTML form generation
      final formDataMap = paymentModel.formData!.toJson();

      paymentNotifier.setPaymentData(paymentModel.paymentUrl!, formDataMap);

      final htmlForm = '''
      <!DOCTYPE html>
      <html>
      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Redirecting to PayFast...</title>
        <style>
          body { 
            font-family: Arial, sans-serif; 
            text-align: center; 
            padding: 20px; 
            background-color: #f5f5f5;
          }
          .loading { 
            color: #333; 
            margin: 20px 0; 
          }
          .spinner {
            border: 4px solid #f3f3f3;
            border-top: 4px solid #3498db;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            animation: spin 2s linear infinite;
            margin: 20px auto;
          }
          @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
          }
        </style>
      </head>
      <body onload="document.forms[0].submit()">
        <form method="post" action="${paymentModel.paymentUrl}">
          ${formDataMap.entries.map((e) => '<input type="hidden" name="${e.key}" value="${e.value}">').join()}
        </form>
        <div class="loading">
          <div class="spinner"></div>
          <h3>Redirecting to PayFast...</h3>
          <p>Please wait while we redirect you to the payment gateway.</p>
        </div>
      </body>
      </html>
      ''';

      // Initialize WebView with proper callback handling
      paymentNotifier.initializeWebView(htmlForm, (status) {
        Navigator.pop(context, status == "success");
      });

      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error starting payment: $e")),
        );
        Navigator.pop(context, false);
      }
    } finally {
      paymentNotifier.setLoading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookingProvider);
    final controller = state.controller;
    final isLoading = state.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text("PayFast Checkout"),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context, false),
        ),
      ),
      body: !_isInitialized || controller == null
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text("Setting up payment..."),
                ],
              ),
            )
          : Stack(
              children: [
                WebViewWidget(controller: controller),
                if (isLoading)
                  Container(
                    color: Colors.black54,
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Colors.white),
                          SizedBox(height: 12),
                          Text(
                            'Loading PayFast...',
                            style: TextStyle(fontSize: 15, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
