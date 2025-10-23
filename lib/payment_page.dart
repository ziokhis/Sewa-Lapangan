import 'package:flutter/material.dart';
import 'qris.dart';
import 'booking_success_page.dart';

class PaymentPage extends StatefulWidget {
  final int totalAmount;
  PaymentPage({required this.totalAmount});

  @override
  _PaymentPageState createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment Method', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Choose Payment', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            SizedBox(height: 4),
            Text('Select your preferred payment method', style: TextStyle(color: Colors.grey[700], fontSize: 14)),
            SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(Icons.payments, size: 32, color: Colors.black),
                title: Text('Pay on Location', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Cash payment\nPay with cash when you arrive at the location', style: TextStyle(fontSize: 13)),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingSuccessPage(
                        courtName: 'Basketball Court A', 
                        date: DateTime.now(),
                        duration: 2, 
                        paymentMethod: 'Cash Payment',
                        totalPrice: widget.totalAmount,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(Icons.qr_code, size: 32, color: Colors.black),
                title: Text('Pay via QRIS', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Digital payment\nScan QR code to pay instantly with your e-wallet', style: TextStyle(fontSize: 13)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QrisPage(amount: widget.totalAmount),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.black, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Booking Policy\nYour payment method can\'t be changed after completing the order.',
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
