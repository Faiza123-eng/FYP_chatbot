import 'package:flutter/material.dart';

class PsychologistListPage extends StatefulWidget {
  const PsychologistListPage({super.key});

  @override
  State<PsychologistListPage> createState() => _PsychologistListPageState();
}

class _PsychologistListPageState extends State<PsychologistListPage> {
  final List<Map<String, String>> allDoctors = [
    {'name': 'Dr. Alayna Rapna', 'specialty': 'Psychologist', 'rating': '4.9'},
    {'name': 'Dr. Kliyap Soroj', 'specialty': 'Therapist', 'rating': '4.6'},
    {'name': 'Dr. Jinkson Selan', 'specialty': 'Psychiatrist', 'rating': '4.7'},
    {'name': 'Dr. Nesrot Qulip', 'specialty': 'Psychologist', 'rating': '4.8'},
    {'name': 'Dr. Ayesha Mirza', 'specialty': 'Clinical Therapist', 'rating': '4.9'},
    {'name': 'Dr. Sahil Sharma', 'specialty': 'Child Psychologist', 'rating': '4.5'},
  ];

  List<bool> expandedStates = [];

  @override
  void initState() {
    super.initState();
    expandedStates = List.filled(allDoctors.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFA6C2A5), Color(0xFF1B5E3A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'All Psychologists',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: allDoctors.length,
        itemBuilder: (context, index) {
          final doctor = allDoctors[index];
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFCFEFCE),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 6,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('assets/images/doctor1.jpg'),
                  ),
                  title: Text(doctor['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(doctor['specialty']!),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      Text(' ${doctor['rating']}'),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            expandedStates[index] = !expandedStates[index];
                          });
                        },
                        child: Icon(
                          expandedStates[index]
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.green.shade700,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),
                if (expandedStates[index])
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      children: [
                        const Text(
                          "Dr. is available for appointments via chat or call. Specializes in anxiety, stress, and adolescent care.",
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                // Book logic
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:  const Color(0xFF1B5E3A),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              icon: const Icon(Icons.calendar_today, size: 16 , color: Colors.white,),
                              label: const Text("Book Now" , style: TextStyle(color: Colors.white),),
                            ),
                            OutlinedButton.icon(
                              onPressed: () {
                                // Contact logic
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.green.shade800,
                                side: BorderSide(color: Colors.green.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              icon: const Icon(Icons.phone),
                              label: const Text("Contact"),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
