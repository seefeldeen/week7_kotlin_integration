import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

void main() {
  runApp(const ShakeQuoteApp());
}

class ShakeQuoteApp extends StatefulWidget {
  const ShakeQuoteApp({super.key});

  @override
  State<ShakeQuoteApp> createState() => _ShakeQuoteAppState();
}

class _ShakeQuoteAppState extends State<ShakeQuoteApp> {
  static const EventChannel _shakeChannel =
  EventChannel('com.example.week7/shake_stream');

  String _quote = "Shake your phone to get motivated!";
  final _quotes = [
    "Believe you can and you're halfway there.",
    "Push yourself, because no one else is going to do it for you.",
    "Dream big. Work hard. Stay focused.",
    "You are stronger than you think.",
  ];

  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = _shakeChannel.receiveBroadcastStream().listen((event) {
      _showRandomQuote();
    });
  }

  void _showRandomQuote() {
    setState(() {
      _quote = _quotes[Random().nextInt(_quotes.length)];
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue.shade50,
        appBar: AppBar(title: const Text("Motivation Shaker")),
        body: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Text(
              _quote,
              key: ValueKey(_quote),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}