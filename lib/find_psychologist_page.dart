import 'package:flutter/material.dart';

class FindPsychologistPage extends StatelessWidget {
  final List<Map<String, String>> recommendedDoctors = [
    {'name': 'Dr. John Doe', 'position': 'Psychiatrist', 'rating': '4.5'},
    {'name': 'Dr. Jane Smith', 'position': 'Psychologist', 'rating': '4.7'},
    {'name': 'Dr. Mark Taylor', 'position': 'Therapist', 'rating': '4.2'},
  ];

  final List<Map<String, String>> recentDoctors = [
    {'name': 'Dr. Anna Black', 'position': 'Psychiatrist', 'rating': '4.5'},
    {'name': 'Dr. Carla White', 'position': 'Psychologist', 'rating': '4.6'},
  ];

  final List<Map<String, String>> allDoctors = [
    {'name': 'Dr. Alice Brown', 'position': 'Therapist', 'rating': '4.6'},
    {'name': 'Dr. Bob White', 'position': 'Psychologist', 'rating': '4.8'},
    {'name': 'Dr. Cindy Lee', 'position': 'Psychiatrist', 'rating': '4.3'},
    {'name': 'Dr. David Green', 'position': 'Therapist', 'rating': '4.0'},
    {'name': 'Dr. Emma Harris', 'position': 'Psychiatrist', 'rating': '4.9'},
    {'name': 'Dr. Frank Moore', 'position': 'Psychologist', 'rating': '4.1'},
  ];

  void showDoctorDetails(BuildContext context, Map<String, String> doctor) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.symmetric(vertical: 20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/images/doctor.png'),
              ),
              SizedBox(height: 10),
              Text(doctor['name']!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Specialization: ${doctor['position']}'),
              Text('Rating: ⭐ ${doctor['rating']}'),
              SizedBox(height: 5),
              Text('Available Hospitals: Indus, Civil, Ziauddin'),
              Text('Timings: 9:00 AM - 5:00 PM'),
              Text('Availability: Available'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Find a Psychologist'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {
              // Add filter functionality here
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 15.0),
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search for a doctor...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),
            ),

            // Recommended Doctors Section
            Container(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recommended Doctors', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 170,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: recommendedDoctors.length,
                      itemBuilder: (context, index) {
                        var doctor = recommendedDoctors[index];
                        return SizedBox(
                          width: 140,
                          child: GestureDetector(
                            onTap: () => showDoctorDetails(context, doctor),
                            child: Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircleAvatar(
                                      radius: 35,
                                      backgroundImage: AssetImage('assets/images/doctor.png'),
                                    ),
                                    SizedBox(height: 8),
                                    Text(doctor['name']!, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                    Text(doctor['position']!),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.star, color: Colors.yellow, size: 14),
                                        Text(' ${doctor['rating']}'),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Recent Doctors Section
            Container(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recent Doctors', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 170,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: recentDoctors.length,
                      itemBuilder: (context, index) {
                        var doctor = recentDoctors[index];
                        return SizedBox(
                          width: 140,
                          child: GestureDetector(
                            onTap: () => showDoctorDetails(context, doctor),
                            child: Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircleAvatar(
                                      radius: 35,
                                      backgroundImage: AssetImage('assets/images/doctor.png'),
                                    ),
                                    SizedBox(height: 8),
                                    Text(doctor['name']!, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                    Text(doctor['position']!),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.star, color: Colors.yellow, size: 14),
                                        Text(' ${doctor['rating']}'),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // All Doctors Section
            Container(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('All Doctors', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: allDoctors.length,
                    itemBuilder: (context, index) {
                      var doctor = allDoctors[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GestureDetector(
                          onTap: () => showDoctorDetails(context, doctor),
                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(10),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 35,
                                    backgroundImage: AssetImage('assets/images/doctor.png'),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(doctor['name']!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                        Text(doctor['position']!),
                                        Row(
                                          children: [
                                            Icon(Icons.star, color: Colors.yellow, size: 16),
                                            Text(' ${doctor['rating']}'),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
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
