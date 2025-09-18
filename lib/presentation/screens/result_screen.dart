import 'dart:io';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String prediction;
  final double? confidence;
  final File? image;
  const ResultScreen({required this.prediction, this.confidence, this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (image != null) Expanded(child: Image.file(image!)),
            SizedBox(height: 12),
            Text(prediction.toUpperCase(), style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            if (confidence != null) Text('Confidence: ${(confidence!*100).toStringAsFixed(1)}%'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
