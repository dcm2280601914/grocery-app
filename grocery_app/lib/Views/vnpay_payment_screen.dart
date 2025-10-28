import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VNPayPaymentScreen extends StatefulWidget {
  final int amount;
  final String orderId;
  final String orderInfo;

  const VNPayPaymentScreen({
    super.key,
    required this.amount,
    required this.orderId,
    required this.orderInfo,
  });

  @override
  State<VNPayPaymentScreen> createState() => _VNPayPaymentScreenState();
}

class _VNPayPaymentScreenState extends State<VNPayPaymentScreen> {
  String? paymentUrl;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _createPaymentUrl();
  }

  Future<void> _createPaymentUrl() async {
    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:3000/create_payment'), // API của bạn
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "amount": widget.amount,
          "orderId": widget.orderId,
          "orderInfo": widget.orderInfo,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          paymentUrl = data["paymentUrl"];
          isLoading = false;
        });
      } else {
        throw Exception("Lỗi tạo link thanh toán");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lỗi: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thanh toán VNPay")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : WebViewWidget(controller: WebViewController()..loadRequest(Uri.parse(paymentUrl!))),
    );
  }
}
