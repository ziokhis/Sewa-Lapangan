import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingSuccessPage extends StatefulWidget {
  final String courtName;
  final DateTime date;
  final int duration;
  final String paymentMethod;
  final int totalPrice;

  BookingSuccessPage({
    required this.courtName,
    required this.date,
    required this.duration,
    required this.paymentMethod,
    required this.totalPrice,
  });

  @override
  _BookingSuccessPageState createState() => _BookingSuccessPageState();
}

class _BookingSuccessPageState extends State<BookingSuccessPage> {
  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d').format(widget.date);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              SizedBox(height: 24),
              CircleAvatar(
                radius: 36,
                backgroundColor: Color(0xFFF7F7F7),
                child: Icon(Icons.check, color: Colors.black, size: 40),
              ),
              SizedBox(height: 24),
              Text('Booking Successful', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
              SizedBox(height: 8),
              Text('Your court has been reserved successfully', style: TextStyle(color: Colors.grey[700], fontSize: 14)),
              SizedBox(height: 32),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Booking Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: Text('Court Name', style: TextStyle(color: Colors.grey[700]))),
                        Text(widget.courtName, style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: Text('Date', style: TextStyle(color: Colors.grey[700]))),
                        Text(dateStr, style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: Text('Duration', style: TextStyle(color: Colors.grey[700]))),
                        Text('${widget.duration} hours', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: Text('Payment Method', style: TextStyle(color: Colors.grey[700]))),
                        Text(widget.paymentMethod, style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Divider(height: 24),
                    Row(
                      children: [
                        Expanded(child: Text('Total Price', style: TextStyle(fontWeight: FontWeight.bold))),
                        Text('Rp. ${widget.totalPrice.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  icon: Icon(Icons.download, color: Colors.white),
                  label: Text('Download Receipt', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  onPressed: () {
                    
                  },
                ),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF7F7F7),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: Text('Back to Home', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
