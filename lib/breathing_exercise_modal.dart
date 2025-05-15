import 'dart:ui';
import 'package:flutter/material.dart';
import 'dart:async';

class BreathingExerciseModal extends StatefulWidget {
  @override
  _BreathingExerciseModalState createState() => _BreathingExerciseModalState();
}

class _BreathingExerciseModalState extends State<BreathingExerciseModal>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  int cycle = 0;
  String phase = "Get Ready";
  bool isRunning = false;
  bool showFinal = false;

  final int inhaleDuration = 4;
  final int holdDuration = 2;
  final int exhaleDuration = 6;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: inhaleDuration),
    );
    Future.delayed(Duration(milliseconds: 1200), () {
      startBreathingCycle();
    });
  }

  void startBreathingCycle() {
    if (cycle >= 3) {
      setState(() {
        showFinal = true;
        phase = "Well done!";
      });
      return;
    }

    setState(() {
      phase = "Inhale";
    });

    _controller.duration = Duration(seconds: inhaleDuration);
    _controller.forward(from: 0).then((_) {
      setState(() {
        phase = "Hold";
      });
      Future.delayed(Duration(seconds: holdDuration), () {
        setState(() {
          phase = "Exhale";
        });
        _controller.duration = Duration(seconds: exhaleDuration);
        _controller.forward(from: 0).then((_) {
          cycle++;
          showMotivationalPrompt();
        });
      });
    });
  }

  void showMotivationalPrompt() {
    setState(() {
      if (cycle == 1) {
        phase = "Good, let's do it again";
      } else if (cycle == 2) {
        phase = "You're almost there";
      }
    });

    Future.delayed(Duration(seconds: 2), () {
      startBreathingCycle();
    });
  }

  void reset() {
    setState(() {
      cycle = 0;
      phase = "Get Ready";
      showFinal = false;
    });
    Future.delayed(Duration(milliseconds: 1200), () {
      startBreathingCycle();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildBreathingUI() {
    return Stack(
      alignment: Alignment.center,
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            color: Colors.transparent,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: BreathingCirclePainter(_controller.value),
                      child: SizedBox(
                        width: 200,
                        height: 200,
                        child: Center(
                          child: Text(
                            phase,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                    blurRadius: 10,
                                    color: Colors.black54,
                                    offset: Offset(1, 2))
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 30),
                if (showFinal)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text("Exit"),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: reset,
                        child: Text("Repeat"),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: buildBreathingUI(),
    );
  }
}

class BreathingCirclePainter extends CustomPainter {
  final double progress;

  BreathingCirclePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 12.0;
    final radius = (size.width - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);

    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final fgPaint = Paint()
      ..shader = SweepGradient(
        colors: [Colors.blueAccent, Colors.cyanAccent],
        startAngle: 0.0,
        endAngle: 6.28,
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);
    double sweepAngle = 2 * 3.1415926 * progress;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -3.14 / 2,
        sweepAngle, false, fgPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
