import 'package:flutter/material.dart';
import 'produk/model/model_produk.dart';
import 'ringkasan_pembayaran.dart';

class DurationPage extends StatefulWidget {
  final Produk produk;
  DurationPage({required this.produk});

  @override
  _DurationPageState createState() => _DurationPageState();
}

class _DurationPageState extends State<DurationPage> {
  final List<Map<String, dynamic>> durations = [
    {'label': '1 Hour', 'desc': 'Perfect for training', 'multiplier': 1},
    {'label': '2 Hours', 'desc': 'Best value for groups', 'multiplier': 2},
    {'label': '3 Hours', 'desc': 'Great for tournaments', 'multiplier': 3},
    {'label': '4 Hours', 'desc': 'Perfect for training', 'multiplier': 4},
    {'label': '5 Hours', 'desc': 'Best value for groups', 'multiplier': 5},
    {'label': '6 Hours', 'desc': 'Great for tournaments', 'multiplier': 6},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Package Duration', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: durations.length,
        itemBuilder: (context, index) {
          final item = durations[index];
          final harga = widget.produk.harga * item['multiplier'];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RingkasanPembayaranPage(
                    produk: widget.produk,
                    durationLabel: item['label'],
                    durationHour: item['multiplier'],
                  ),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 16),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['label'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            SizedBox(height: 4),
                            Text(item['desc'], style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Rp ${harga.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('per session', style: TextStyle(color: Colors.grey[600], fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
