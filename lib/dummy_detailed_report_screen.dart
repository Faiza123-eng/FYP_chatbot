import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DummyDetailedReportScreen extends StatelessWidget {
  final List<FlSpot> dummyData = [
    FlSpot(0, 20),
    FlSpot(1, 40),
    FlSpot(2, 60),
    FlSpot(3, 80),
    FlSpot(4, 60),
    FlSpot(5, 40),
    FlSpot(6, 20),
  ];

  Widget buildDummyGraph(String title, Color color) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.green)),
            SizedBox(
              height: 150,
              child: LineChart(
                LineChartData(
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: true),
                  gridData: FlGridData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: dummyData,
                      isCurved: true,
                      color: color,
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Complete Detailed Report (Preview)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildDummyGraph("Stress Level", Colors.redAccent),
            buildDummyGraph("Sleep Quality", Colors.blue),
            buildDummyGraph("Energy Level", Colors.orange),
            buildDummyGraph("Motivation", Colors.purple),
            buildDummyGraph("Emoji Mood", Colors.teal),
            const SizedBox(height: 20),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text("Want to unlock real detailed reports?",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        // Navigate to subscription screen
                        Navigator.pushNamed(context, '/subscribe');
                      },
                      child: Text("Subscribe Now"),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}