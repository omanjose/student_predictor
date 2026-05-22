import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Offline Student Performance Predictor using Data Mining',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'This enhanced MVP will include local authentication, CSV import/export, and optional TensorFlow Lite inference. All data will remain on device.',
            ),
            SizedBox(height: 12),
            Text('Developed for Academic purpose'),
            SizedBox(height: 4),
            Text('Version: 1.1.0'),
            SizedBox(height: 12),
            Text('Privacy: Data will stay local on the device.'),
          ],
        ),
      ),
    );
  }
}
