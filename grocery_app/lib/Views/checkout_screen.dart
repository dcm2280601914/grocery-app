import 'package:flutter/material.dart';
import 'package:grocery_app/Views/vnpay_payment_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String address = '';
  String phone = '';
  String email = '';
  String paymentMethod = 'COD';

  void _submitOrder() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (paymentMethod == 'VNPAY') {
        // ⚡ Điều hướng sang màn hình VNPay
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VNPayPaymentScreen(
              amount: 100000, // ⚠️ thay bằng tổng tiền thật của đơn hàng
              orderId: DateTime.now().millisecondsSinceEpoch.toString(),
              orderInfo: "Thanh toán đơn hàng Grocery App",
            ),
          ),
        ).then((result) {
          if (result == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Thanh toán VNPay thành công!')),
            );
            Navigator.pop(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Thanh toán VNPay thất bại hoặc bị hủy!')),
            );
          }
        });
      } else {
        // Thanh toán khi nhận hàng (COD)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đặt hàng thành công! Thanh toán khi nhận hàng.')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Thông tin khách hàng",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              // Họ và tên
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Họ và tên",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Vui lòng nhập họ tên' : null,
                onSaved: (value) => name = value!,
              ),
              const SizedBox(height: 10),

              // Số điện thoại
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Số điện thoại",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value!.isEmpty ? 'Vui lòng nhập số điện thoại' : null,
                onSaved: (value) => phone = value!,
              ),
              const SizedBox(height: 10),

              // Địa chỉ
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Địa chỉ giao hàng",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Vui lòng nhập địa chỉ' : null,
                onSaved: (value) => address = value!,
              ),
              const SizedBox(height: 10),

              // Email (tùy chọn)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Email (không bắt buộc)",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                onSaved: (value) => email = value ?? '',
              ),

              const SizedBox(height: 30),

              // Phương thức thanh toán
              const Text(
                "Phương thức thanh toán",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              RadioListTile(
                title: const Text("Thanh toán khi nhận hàng (COD)"),
                value: "COD",
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() => paymentMethod = value.toString());
                },
              ),
              RadioListTile(
                title: const Text("Thanh toán qua VNPay"),
                value: "VNPAY",
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() => paymentMethod = value.toString());
                },
              ),

              const SizedBox(height: 30),

              // Nút xác nhận đặt hàng
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Xác nhận đặt hàng",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
