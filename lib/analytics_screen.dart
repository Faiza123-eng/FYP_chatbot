import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFE0F7FA), // Light teal background for container
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "My Activity",
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF0A3D62), // Dark Navy Blue for header
                    ),
                  ),
                  SizedBox(height: 10),
                  ToggleButtons(
                    borderRadius: BorderRadius.circular(30),
                    isSelected: [true, false, false],
                    onPressed: (index) {},
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Day"),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Week"),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Month"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  // Custom Circle Progress Indicator with steps text inside
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Circular Progress Indicator
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: CircularProgressIndicator(
                          value: 8567 / 10000, // Progress value
                          backgroundColor: Color(
                              0xFFB2EBF2), // Light teal background for circle
                          valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFF0A3D62)), // Dark Navy Blue progress
                          strokeWidth: 12,
                        ),
                      ),
                      // Steps text inside the circle
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Today Steps",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF38ADA9), // Teal for label text
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "8567",
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Color(
                                  0xFF0A3D62), // Dark Navy Blue for step count
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "10000 Steps",
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF38ADA9), // Teal for goal text
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  AspectRatio(
                    aspectRatio: 1.5,
                    child: BarChart(
                      BarChartData(
                        gridData: FlGridData(show: false), // Disable grid lines
                        borderData:
                            FlBorderData(show: false), // Remove chart borders
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                                showTitles: false), // No numbers on the left
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(
                                showTitles: false), // No numbers on the right
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(
                                showTitles: false), // No numbers on the top
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                const days = [
                                  "12",
                                  "13",
                                  "14",
                                  "15",
                                  "16",
                                  "17",
                                  "18",
                                  "19"
                                ];
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    days[value.toInt() % days.length],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color:
                                          Color(0xFF0A3D62), // Dark Navy Blue
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: List.generate(
                          8,
                          (i) => BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: [4, 7, 6, 3, 6, 8, 7, 6][i].toDouble(),
                                color: Color(
                                    0xFF0A3D62), // Dark Navy Blue for bars
                                width: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
