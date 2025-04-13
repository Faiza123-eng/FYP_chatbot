import 'package:flutter/material.dart';
import 'package:heartheard/psychologist_list_page.dart';

class FindPsychologistPage extends StatelessWidget {
  final List<Map<String, String>> topDoctors = [
    {'name': 'Dr. Mesdrew Liyan', 'specialty': 'Psychiatrist', 'rating': '4.9', 'image': 'assets/images/doctor1.jpg'},
    {'name': 'Dr. Dreben Dilan', 'specialty': 'Psychologist', 'rating': '4.5', 'image': 'assets/images/doctor2.jpg'},
    {'name': 'Dr. Sara Faisal', 'specialty': 'Nurse', 'rating': '4.8', 'image': 'assets/images/doctor2.jpg'},
    {'name': 'Dr. Hamza Ali ', 'specialty': 'Psychiatrist', 'rating': '4.1', 'image': 'assets/images/doctor1.jpg'},
    {'name': 'Dr. John Brew', 'specialty': 'Therapist', 'rating': '4.2', 'image': 'assets/images/doctor2.jpg'},
  ];

  final List<Map<String, String>> categories = [
    {'icon': '🧠', 'label': 'Psychiatrist'},
    {'icon': '💬', 'label': 'Psychologist'},
    {'icon': '🧑‍⚕️', 'label': 'Therapist'},
    {'icon': '🌿', 'label': 'Life Coach'},
    {'icon': '📘', 'label': 'Counselor'},
    {'icon': '🧬', 'label': 'Neurologist'},
    {'icon': '🧘', 'label': 'Mindfulness'},
    {'icon': '🌼', 'label': 'Self-Care'},
  ];


  FindPsychologistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gradient = const LinearGradient(
      colors: [Color(0xFFA6C2A5), Color(0xFF1B5E3A)],
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Find a Psychologist"),
        centerTitle: true,
        backgroundColor: const Color(0xFFCFEFCE),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 🔍 Search Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search Doctor',
                    prefixIcon: const Icon(Icons.search),
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // 📢 Promo Banner
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(20),
                height: 120,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "How to save your life from stress?",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Seek advice from our experienced psychologists.",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🧭 Categories
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Categories",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 110, // taller containers
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          return Container(
                            width: 100, // wider containers
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade300),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade200,
                                  blurRadius: 4,
                                  offset: const Offset(2, 2),
                                )
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(category['icon']!, style: const TextStyle(fontSize: 28)),
                                const SizedBox(height: 8),
                                Text(
                                  category['label']!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 13),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),



              // 🧑‍⚕️ Top Psychologists
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Top Psychologists",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const PsychologistListPage()),
                        );
                      },
                      child: const Text("View All"),
                    ),
                  ],
                ),
              ),

              // 👨‍⚕️ Horizontal Doctors
              SizedBox(
                height: 190,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: topDoctors.length,
                  itemBuilder: (context, index) {
                    final doctor = topDoctors[index];
                    return Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(doctor['image']!),
                            onBackgroundImageError: (_, __) =>
                            const Icon(Icons.person, size: 30),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            doctor['name']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(doctor['specialty']!, style: const TextStyle(fontSize: 12)),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 14),
                              Text(' ${doctor['rating']}', style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),


    );
  }
}
