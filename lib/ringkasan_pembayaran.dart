import 'package:flutter/material.dart';
import 'produk/model/model_produk.dart';
import 'package:intl/intl.dart';
import 'payment_page.dart'; 

class RingkasanPembayaranPage extends StatefulWidget {
  final Produk produk;
  final String durationLabel;
  final int durationHour;

  RingkasanPembayaranPage({
    required this.produk,
    required this.durationLabel,
    required this.durationHour,
  });

  @override
  State<RingkasanPembayaranPage> createState() => _RingkasanPembayaranPageState();
}

class _RingkasanPembayaranPageState extends State<RingkasanPembayaranPage> {
  @override
  Widget build(BuildContext context) {
    final serviceFee = 5000;
    final subtotal = widget.produk.harga * widget.durationHour;
    final total = subtotal + serviceFee;
    final today = DateFormat('EEE, MMM d').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.black),
        title: Text('Order Summary', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.produk.nama, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey[700]),
                      SizedBox(width: 4),
                      Text('Jalan Cibalok, Blok 31b', style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 16, color: Colors.grey[700]),
                      SizedBox(width: 8),
                      Text('Date', style: TextStyle(fontWeight: FontWeight.w500)),
                      Spacer(),
                      Text('Today, $today', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.timer, size: 16, color: Colors.grey[700]),
                      SizedBox(width: 8),
                      Text('Duration', style: TextStyle(fontWeight: FontWeight.w500)),
                      Spacer(),
                      Text('${widget.durationHour} Hours', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Divider(height: 24),
                  Row(
                    children: [
                      Icon(Icons.local_offer, size: 16, color: Colors.grey[700]),
                      SizedBox(width: 8),
                      Text('Price per Hour', style: TextStyle(fontWeight: FontWeight.w500)),
                      Spacer(),
                      Text('Rp. ${widget.produk.harga.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Text('Subtotal (${widget.durationHour} hours)', style: TextStyle(color: Colors.grey[700])),
                      Spacer(),
                      Text('Rp. ${subtotal.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Service Fee', style: TextStyle(color: Colors.grey[700])),
                      Spacer(),
                      Text('Rp. ${serviceFee.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Divider(height: 24),
                  Row(
                    children: [
                      Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Spacer(),
                      Text('Rp. ${total.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.black, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Booking Policy', style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text(
                          'Free cancellation up to 5 hours before your booking time. Equipment rental available on-site.',
                          style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentPage(totalAmount: total),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Choose Payment Method', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
