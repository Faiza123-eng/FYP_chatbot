import 'dart:ui';
import 'package:flutter/material.dart';
import 'quote_data.dart';

String getQuoteOfTheDay() {
  final today = DateTime.now();
  final index = today.difference(DateTime(2025)).inDays % inspirationalQuotes.length;
  return inspirationalQuotes[index];
}

class QuoteModal extends StatefulWidget {
  @override
  _QuoteModalState createState() => _QuoteModalState();
}

class _QuoteModalState extends State<QuoteModal> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  final String quote = getQuoteOfTheDay();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _dismiss,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: FadeTransition(
            opacity: _opacityAnimation,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Blur just behind the quote
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.85,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                      color: Colors.white.withOpacity(0.15),
                      child: Text(
                        '"$quote"',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          shadows: [
                            Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 2),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
