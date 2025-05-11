import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:heartheard/subscription_screen.dart';

import 'dummy_detailed_report_screen.dart';

class ReportsAnalyticsScreen extends StatefulWidget {
  @override
  _ReportsAnalyticsScreenState createState() => _ReportsAnalyticsScreenState();
}

class _ReportsAnalyticsScreenState extends State<ReportsAnalyticsScreen> {
  bool isLoading = true;
  bool isPremiumUser = false; // Replace with actual premium user check
  Map<String, List<FlSpot>> moodSpots = {
    'stressLevel': [],
    'sleepQuality': [],
    'energyLevel': [],
    'motivation': [],
    'emojiMood': [],
  };
  List<String> days = [];

  @override
  void initState() {
    super.initState();
    fetchMoodData();
  }

  Future<void> fetchMoodData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final uid = user.uid;
    final today = DateTime.now();
    final firestore = FirebaseFirestore.instance;

    Map<String, List<FlSpot>> tempData = {
      'stressLevel': [],
      'sleepQuality': [],
      'energyLevel': [],
      'motivation': [],
      'emojiMood': [],
    };
    List<String> dayLabels = [];

    Map<String, int> emojiToScore = {
      '😄': 5,
      '🙂': 4,
      '😐': 3,
      '🙁': 2,
      '😢': 1,
    };

    for (int i = 6; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final dateStr = "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
      final doc = await firestore
          .collection('mood_logs')
          .doc(uid)
          .collection('daily_logs')
          .doc(dateStr)
          .get();

      dayLabels.add("${date.day}/${date.month}");

      if (doc.exists) {
        final data = doc.data()!;
        tempData['stressLevel']!.add(FlSpot((6 - i).toDouble(), (data['stressLevel'] ?? 0) * 20.0));
        tempData['sleepQuality']!.add(FlSpot((6 - i).toDouble(), (data['sleepQuality'] ?? 0) * 20.0));
        tempData['energyLevel']!.add(FlSpot((6 - i).toDouble(), (data['energyLevel'] ?? 0) * 20.0));
        tempData['motivation']!.add(FlSpot((6 - i).toDouble(), (data['motivation'] ?? 0) * 20.0));

        final emoji = data['emojiMood'];
        final emojiScore = emojiToScore[emoji] ?? 3; // Default to neutral
        tempData['emojiMood']!.add(FlSpot((6 - i).toDouble(), emojiScore * 20.0));
      } else {
        tempData['stressLevel']!.add(FlSpot((6 - i).toDouble(), 0));
        tempData['sleepQuality']!.add(FlSpot((6 - i).toDouble(), 0));
        tempData['energyLevel']!.add(FlSpot((6 - i).toDouble(), 0));
        tempData['motivation']!.add(FlSpot((6 - i).toDouble(), 0));
        tempData['emojiMood']!.add(FlSpot((6 - i).toDouble(), 0));
      }
    }

    setState(() {
      moodSpots = tempData;
      days = dayLabels;
      isLoading = false;
    });
  }

  Widget buildMoodGraph(String title, List<FlSpot> spots, Color color, {bool isLocked = false}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal)),
            SizedBox(
              height: 150,
              child: isLocked
                  ? Stack(
                children: [
                  Center(child: Text('Locked', style: TextStyle(fontSize: 16, color: Colors.grey))),
                  Center(child: Icon(Icons.lock, color: Colors.grey)),
                ],
              )
                  : LineChart(
                LineChartData(
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 24,
                        getTitlesWidget: (value, meta) {
                          int index = value.toInt();
                          if (index >= 0 && index < days.length) {
                            return Text(days[index],
                                style: TextStyle(
                                    fontSize: 10, color: Colors.black54));
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                          showTitles: true,
                          interval: 20,
                          getTitlesWidget: (value, meta) => Text(
                              "${value.toInt()}%",
                              style: TextStyle(
                                  fontSize: 10, color: Colors.black54))),
                    ),
                  ),
                  borderData: FlBorderData(show: true),
                  gridData: FlGridData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: color,
                      barWidth: 4,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(show: true, color: color.withOpacity(0.3)),
                    )
                  ],
                ),
              ),
            ),
            if (isPremiumUser)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text('Summary: This is a weekly report for your $title trend.'),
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
        backgroundColor: Colors.teal[100],
        title: Text('Reports & Analytics'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildMoodGraph("Stress Level", moodSpots['stressLevel']!, Colors.redAccent),
            if (isPremiumUser) ...[
              buildMoodGraph("Sleep Quality", moodSpots['sleepQuality']!, Colors.blue),
              buildMoodGraph("Energy Level", moodSpots['energyLevel']!, Colors.orange),
              buildMoodGraph("Motivation", moodSpots['motivation']!, Colors.purple),
              buildMoodGraph("Emoji Mood", moodSpots['emojiMood']!, Colors.teal),
            ] else ...[
              buildMoodGraph("Sleep Quality", [], Colors.blue, isLocked: true),
              buildMoodGraph("Energy Level", [], Colors.orange, isLocked: true),
              buildMoodGraph("Motivation", [], Colors.purple, isLocked: true),
              buildMoodGraph("Emoji Mood", [], Colors.teal, isLocked: true),
            ],
            SizedBox(height: 20),
            if (!isPremiumUser)
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => DummyDetailedReportScreen()));
                },
                child: Text('Preview Complete Detailed Report'),
              ),
            if (!isPremiumUser)
              Card(
                margin: const EdgeInsets.symmetric(vertical: 20),
                child: ListTile(
                  leading: Icon(Icons.lock, color: Colors.teal),
                  title: Text('Unlock Full Reports',
                      style: TextStyle(
                          color: Colors.teal,
                          fontWeight: FontWeight.bold)),
                  subtitle: Text('Subscribe to access all detailed analytics.'),
                  trailing: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => SubscriptionScreen()));
                    },
                    child: Text('Subscribe'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}