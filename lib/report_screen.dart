import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:heartheard/HomeScreen.dart';
import 'package:heartheard/analytics_screen.dart';

class ReportScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Back Button
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Color(0xFF001f3f)),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(
                    width: 140), // Add spacing between back button and profile
                Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Color.fromARGB(
                          255, 184, 226, 247), // Light blue background
                      child: Icon(Icons.person,
                          size: 50, color: Color(0xFF1E88E5)),
                    ),
                    SizedBox(height: 10),
                    Text('Berit Elisabeth',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF001f3f))),
                  ],
                ),
              ],
            ),
            Divider(height: 10, color: Color(0xFF001f3f)),

            // Practices and Meditations Section
            _buildStatSection('Practices', '13', '4:23:04'),
            _buildStatSection('Meditations', '6', '0:55:04'),

            // Statistics Section
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text('Statistics',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF001f3f))),
            ),
            Expanded(
              child: LineChart(LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 20,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(color: Color(0xFF001f3f)),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = [
                          "Mon",
                          "Tue",
                          "Wed",
                          "Thu",
                          "Fri",
                          "Sat",
                          "Sun"
                        ];
                        return Text(
                          days[value.toInt() % days.length],
                          style: TextStyle(color: Color(0xFF001f3f)),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true, // Enables borders
                  border: Border(
                    left: BorderSide(
                        color: Color(0xFF001f3f), width: 1), // Y-axis
                    bottom: BorderSide(
                        color: Color(0xFF001f3f), width: 1), // X-axis
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 50),
                      FlSpot(1, 80),
                      FlSpot(2, 60),
                      FlSpot(3, 100),
                      FlSpot(4, 70),
                      FlSpot(5, 90),
                      FlSpot(6, 40),
                    ],
                    isCurved: true,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF38ADA9),
                        Color(0xFF38ADA9).withOpacity(0.5)
                      ], // At least two colors
                    ),
                    barWidth: 4,
                    belowBarData: BarAreaData(
                      show: false, // Disable shaded area
                    ),
                    dotData: FlDotData(show: false),
                  ),
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 30),
                      FlSpot(1, 60),
                      FlSpot(2, 90),
                      FlSpot(3, 40),
                      FlSpot(4, 80),
                      FlSpot(5, 50),
                      FlSpot(6, 70),
                    ],
                    isCurved: true,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF001f3f),
                        Color(0xFF001f3f).withOpacity(0.5)
                      ],
                    ),
                    barWidth: 4,
                    belowBarData: BarAreaData(
                      show: false,
                    ),
                    dotData: FlDotData(show: false),
                  ),
                ],
              )),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF001f3f),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Analytics',
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
              (route) => false,
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AnalyticsScreen()),
            );
          }
        },
      ),
    );
  }

  // Method to build stat rows for Practices and Meditations
  Widget _buildStatSection(String title, String sessions, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF001f3f)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Sessions $sessions',
                  style: TextStyle(color: Color(0xFF38ADA9))),
              Text('Time $time', style: TextStyle(color: Color(0xFF38ADA9))),
            ],
          ),
        ],
      ),
    );
  }
}
