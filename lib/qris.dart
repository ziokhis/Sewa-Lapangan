import 'package:flutter/material.dart';
import 'booking_success_page.dart';

class QrisPage extends StatefulWidget {
  final int amount;
  QrisPage({required this.amount});

  @override
  _QrisPageState createState() => _QrisPageState();
}

class _QrisPageState extends State<QrisPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('QRIS Payment', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            SizedBox(height: 16),
            Text('Payment Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 8),
            Text('Rp ${widget.amount.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
            SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
              ),
              padding: EdgeInsets.all(16),
              child: Image.asset(
                'assets/images/QR.png', 
                width: 160,
                height: 160,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 24),
            Text('Scan to Pay', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 8),
            Text(
              'Point your camera at the QR code\nOpen your mobile banking or e-wallet app and scan the QR code above to complete your payment',
              style: TextStyle(color: Colors.grey[700], fontSize: 13),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                icon: Icon(Icons.check, color: Colors.white),
                label: Text('I Have Paid', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingSuccessPage(
                        courtName: 'Basketball Court A', 
                        date: DateTime.now(),
                        duration: 2, 
                        paymentMethod: 'QRIS',
                        totalPrice: widget.amount,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share, size: 20, color: Colors.grey[700]),
                SizedBox(width: 8),
                Text('Share', style: TextStyle(color: Colors.grey[700])),
                SizedBox(width: 24),
                Icon(Icons.save_alt, size: 20, color: Colors.grey[700]),
                SizedBox(width: 8),
                Text('Save', style: TextStyle(color: Colors.grey[700])),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
