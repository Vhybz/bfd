import 'dart:io';
import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  final File originalImage;
  final bool isFracture;
  final double confidence;

  const ResultScreen({
    super.key,
    required this.originalImage,
    required this.isFracture,
    required this.confidence,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  double _sliderValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Analysis Result"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24.0),
              child: Stack(
                children: [
                  Image.file(widget.originalImage),
                  Opacity(
                    opacity: _sliderValue,
                    child: Image.asset('assets/images/heatmap.jpg', fit: BoxFit.cover),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Heatmap Intensity',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            Slider(
              value: _sliderValue,
              min: 0.0,
              max: 1.0,
              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                });
              },
            ),
            const SizedBox(height: 30),
            Text(
              widget.isFracture ? "Fracture Detected" : "No Fracture Detected",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: widget.isFracture ? Colors.red : Colors.green,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              "Confidence: ${(widget.confidence * 100).toStringAsFixed(2)}%",
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            const Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "Disclaimer: This is a preliminary analysis and not a substitute for professional medical advice. Always consult a qualified healthcare provider for diagnosis and treatment.",
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
