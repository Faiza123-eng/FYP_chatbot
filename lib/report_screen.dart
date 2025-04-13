import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:heartheard/HomeScreen.dart';
import 'package:heartheard/analytics_screen.dart';

class ReportScreen extends StatelessWidget {
  final Color deepGreen = Color(0xFF1B5E3A);
  final Color lightGreen = Color(0xFFDFF5E3);
  final Color accentPurple = Color(0xFFB99AFF);
  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Color(0xFF1B5E3A), // primaryGreen
          onPressed: () => Navigator.pop(context),
        ),
        const SizedBox(width: 16),
        const CircleAvatar(
          radius: 32,
          backgroundColor: Color(0xFFDFF5E3),
          child: Icon(Icons.person, size: 36, color: Color(0xFF1B5E3A)),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Berit Elisabeth',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E3A),
                )),
            Text('Therapy Progress',
                style: TextStyle(
                  color: Color(0xFF9E9E9E),
                )),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              _buildHeader(context),
              SizedBox(height: 20),
              SizedBox(height: 24),
              _buildProgressCard(),
              SizedBox(height: 20),

              // Health PDF Reports Section
              Text(
                "Mental Health Reports",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: deepGreen),
              ),
              SizedBox(height: 10),
              _buildPdfTile("mental_health_apr_2025.pdf", "2.3 MB"),
              _buildPdfTile("stress_levels_mar_2025.pdf", "1.1 MB"),
              SizedBox(height: 20),
              _buildExercisesSection(),
              SizedBox(height: 24),


              // Graph section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Weekly Mental State",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: deepGreen,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: accentPurple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Weekly",
                      style: TextStyle(color: accentPurple),
                    ),
                  )
                ],
              ),
              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: SizedBox(
                  height: 200,
                  child: LineChart(
                    LineChartData(
                      minY: 0,
                      maxY: 100,
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        getDrawingHorizontalLine: (value) => FlLine(
                          color: Colors.grey.withOpacity(0.2),
                          strokeWidth: 1,
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            interval: 20,
                            reservedSize: 32,
                            getTitlesWidget: (value, meta) => Text(
                              "${value.toInt()}%",
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                            ),
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              const days = ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"];
                              if (value >= 0 && value < days.length) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    days[value.toInt()],
                                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          isCurved: true,
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF1B5E3A), // Deep Green
                              Color(0xFF6CA8F1), // Soft Blue
                            ],
                          ),
                          barWidth: 4,
                          isStrokeCapRound: true,
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF6CA8F1).withOpacity(0.3),
                                Color(0xFF1B5E3A).withOpacity(0.2),
                                Colors.transparent,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                          dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, percent, barData, index) {
                              return FlDotCirclePainter(
                                radius: 4,
                                color: Color(0xFF1B5E3A), // Your green color
                                strokeWidth: 1,
                                strokeColor: Colors.white,
                              );
                            },
                          ),

                          spots: [
                            FlSpot(0, 40),
                            FlSpot(1, 60),
                            FlSpot(2, 90),
                            FlSpot(3, 70),
                            FlSpot(4, 80),
                            FlSpot(5, 50),
                            FlSpot(6, 65),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),


              SizedBox(height: 24),

              // Summary Report
              Text("Summary",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: deepGreen)),
              SizedBox(height: 8),
              _buildSummaryRow("Stress Level", "Moderate", Colors.orange),
              _buildSummaryRow("Depression Score", "Low", Colors.green),
              _buildSummaryRow("Overall Mental Health", "Improving", Colors.blue),
              SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () async {
                  final snackBar = SnackBar(content: Text('Downloading PDF...'));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);

                  // Simulated download delay
                  await Future.delayed(Duration(seconds: 2));

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('PDF downloaded successfully!')),
                  );
                },

                icon: Icon(Icons.download,size: 18, // smaller icon
                    color: Colors.white),
                label: Text("Download PDF Report",  style: TextStyle(
                  color: Colors.white, // make text white
                  fontSize: 14,        // smaller text
                ),),

                style: ElevatedButton.styleFrom(
                  backgroundColor: deepGreen,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8), // smaller padding
                  textStyle: TextStyle(fontSize: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: deepGreen,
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


  Widget _buildPdfTile(String name, String size) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.picture_as_pdf, color: Colors.redAccent),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text(size, style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16)
        ],
      ),
    );
  }
  Widget _buildProgressCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFE9F6F1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.favorite, color: Color(0xFF1B5E3A)),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Today's Progress", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("You’ve completed 4 of 8 exercises today", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: 0.5,
                strokeWidth: 6,
                backgroundColor: Colors.white,
                valueColor: AlwaysStoppedAnimation(Color(0xFF1B5E3A)),
              ),
              Text("4/8", style: TextStyle(color: Color(0xFF1B5E3A))),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildExercisesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Today's Exercises", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        _exerciseTile("Deep Breathing", "5 mins • AI Guided", true),
        _exerciseTile("Progressive Muscle Relaxation", "10 mins • Game", false),
        _exerciseTile("Cognitive Reframing", "7 mins • Chat", false),
      ],
    );
  }

  Widget _exerciseTile(String title, String subtitle, bool done) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: ListTile(
        leading: Icon(Icons.accessibility_new_rounded, color: Color(0xFF1B5E3A)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: done
            ? Icon(Icons.check_circle, color: Color(0xFF1B5E3A))
            : Icon(Icons.radio_button_unchecked, color: Colors.grey),
      ),
    );
  }


  Widget _buildSummaryRow(String label, String value, Color dotColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(radius: 6, backgroundColor: dotColor),
          SizedBox(width: 10),
          Text(label,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          Spacer(),
          Text(value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
