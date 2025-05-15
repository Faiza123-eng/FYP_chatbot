import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:heartheard/login.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'breathing_exercise_modal.dart';
import 'quote_modal.dart';
import 'Gratitude_Modal.dart';
import 'therapeutic_screen.dart';
import 'SearchPage.dart';
import 'report_screen.dart';
import 'FavoritePage.dart';
import 'avatar_page.dart';
import 'view_profile_page.dart';
import 'find_psychologist_page.dart';
import 'community_support.dart';
import 'stress_exercise_screen.dart';
import 'PTSDScreen.dart';
import 'GriefScreen.dart';
import 'DepressionScreen.dart';
import 'AnxietyScreen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showPopup = false;
  bool _hasLoggedToday = false;
  int _selectedIndex = 0;
  String? _userName;
  String? _userEmail;

  Map<String, dynamic> _answers = {
    'emojiMood': null,
    'stressLevel': 3.0,
    'sleepQuality': 3.0,
    'energyLevel': 3.0,
    'motivation': 3.0,
  };

  @override
  void initState() {
    super.initState();
    _fetchUserData();
    _checkMoodLogStatus();
    _checkUserDemographics();
  }

  Future<void> _fetchUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      setState(() {
        _userName = doc.data()?['name'] ?? 'User';
        _userEmail = user.email ?? 'Email@example.com';
      });
    }
  }

  Future<void> _checkUserDemographics() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      final data = doc.data()?['demographics'] ?? {};

      if (data['age'] == null || data['height'] == null || data['weight'] == null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => _buildDemographicsDialog(context),
          );
        });
      }
    }
  }



  Future<void> _checkMoodLogStatus() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final doc = await FirebaseFirestore.instance
        .collection('mood_logs')
        .doc(user.uid)
        .collection('daily_logs')
        .doc(today)
        .get();

    final shouldShow = !doc.exists;
    setState(() {
      _hasLoggedToday = doc.exists;
      _showPopup = shouldShow;
    });

    if (shouldShow) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => _buildPopup(context),
        );
      });
    }
  }

  Future<void> _submitMoodLog() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    await FirebaseFirestore.instance
        .collection('mood_logs')
        .doc(user.uid)
        .collection('daily_logs')
        .doc(today)
        .set({
      'timestamp': FieldValue.serverTimestamp(),
      'emojiMood': _answers['emojiMood'],
      'stressLevel': _answers['stressLevel'],
      'sleepQuality': _answers['sleepQuality'],
      'energyLevel': _answers['energyLevel'],
      'motivation': _answers['motivation'],
    });

    setState(() {
      _hasLoggedToday = true;
      _showPopup = false;
    });
  }

  Widget _buildPopup(BuildContext context) {
    return AlertDialog(
      title: const Text('How are you feeling today?'),
      content: StatefulBuilder(
        builder: (context, setState) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('1. How do you feel right now?'),
                Wrap(
                  spacing: 10,
                  children: ['😊', '😐', '😢', '😡', '😫'].map((emoji) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _answers['emojiMood'] = emoji;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _answers['emojiMood'] == emoji
                              ? Colors.blue.shade100
                              : Colors.transparent,
                        ),
                        padding: const EdgeInsets.all(6),
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 30),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 15),
                const Text('2. Stress level (1–5)'),
                Slider(
                  value: _answers['stressLevel'],
                  onChanged: (val) {
                    setState(() {
                      _answers['stressLevel'] = val;
                    });
                  },
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _answers['stressLevel'].toStringAsFixed(0),
                ),
                const Text('3. Sleep quality (1–5)'),
                Slider(
                  value: _answers['sleepQuality'],
                  onChanged: (val) {
                    setState(() {
                      _answers['sleepQuality'] = val;
                    });
                  },
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _answers['sleepQuality'].toStringAsFixed(0),
                ),
                const Text('4. Energy level (1–5)'),
                Slider(
                  value: _answers['energyLevel'],
                  onChanged: (val) {
                    setState(() {
                      _answers['energyLevel'] = val;
                    });
                  },
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _answers['energyLevel'].toStringAsFixed(0),
                ),
                const Text('5. Motivation (1–5)'),
                Slider(
                  value: _answers['motivation'],
                  onChanged: (val) {
                    setState(() {
                      _answers['motivation'] = val;
                    });
                  },
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _answers['motivation'].toStringAsFixed(0),
                ),
              ],
            ),
          );
        },
      ),
      actions: [
        TextButton(
          onPressed: () {
            setState(() {
              _showPopup = false;
            });
            Navigator.of(context).pop();
          },
          child: const Text('Not Now'),
        ),
        ElevatedButton(
          onPressed: () async {
            await _submitMoodLog();
            if (!mounted) return;
            Navigator.of(context).pop();
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }

  // Widget _buildDemographicsDialog(BuildContext context) {
  //   double age = 20;
  //   double height = 160;
  //   double weight = 60;
  //   bool chronicIllness = false;
  //   bool onMedication = false;
  //   String gender = 'Male';
  //   double screenTime = 5;
  //   double physicalActivity = 3;
  //
  //   return AlertDialog(
  //     title: const Text("Let's complete your health profile"),
  //     content: StatefulBuilder(
  //       builder: (context, setState) {
  //         return SingleChildScrollView(
  //           child: Column(
  //             children: [
  //               // DropdownButton<String>(
  //               //   value: gender,
  //               //   items: ['Male', 'Female', 'Other']
  //               //       .map((val) => DropdownMenuItem(value: val, child: Text(val)))
  //               //       .toList(),
  //               //   onChanged: (val) => setState(() => gender = val!),
  //               // ),
  //               InputDecorator(
  //                 decoration: InputDecoration(
  //                   labelText: 'Gender',
  //                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
  //                   contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  //                 ),
  //                 child: DropdownButtonHideUnderline(
  //                   child: DropdownButton<String>(
  //                     value: gender,
  //                     icon: const Icon(Icons.arrow_drop_down),
  //                     isExpanded: true,
  //                     items: ['Male', 'Female', 'Other']
  //                         .map((val) => DropdownMenuItem(value: val, child: Text(val)))
  //                         .toList(),
  //                     onChanged: (val) => setState(() => gender = val!),
  //                   ),
  //                 ),
  //               ),
  //
  //               _sliderField('Age', age, 10, 80, (val) => setState(() => age = val)),
  //               _sliderField('Height (cm)', height, 100, 210, (val) => setState(() => height = val)),
  //               _sliderField('Weight (kg)', weight, 30, 150, (val) => setState(() => weight = val)),
  //               _switchField('Chronic Illness?', chronicIllness, (val) => setState(() => chronicIllness = val)),
  //               _switchField('On Medication?', onMedication, (val) => setState(() => onMedication = val)),
  //               _sliderField('Screen time (hrs/day)', screenTime, 0, 12, (val) => setState(() => screenTime = val)),
  //               _sliderField('Physical activity (hrs/week)', physicalActivity, 0, 15, (val) => setState(() => physicalActivity = val)),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //     actions: [
  //       ElevatedButton(
  //         onPressed: () async {
  //           final user = FirebaseAuth.instance.currentUser;
  //           await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
  //             'demographics': {
  //               'age': age.toInt(),
  //               'height': height.toInt(),
  //               'weight': weight.toInt(),
  //               'gender': gender,
  //               'chronicIllness': chronicIllness,
  //               'onMedication': onMedication,
  //               'screenTime': screenTime.toInt(),
  //               'physicalActivity': physicalActivity.toInt()
  //             }
  //           }, SetOptions(merge: true));
  //           Navigator.of(context).pop();
  //         },
  //         child: const Text("Save", style: TextStyle(color: Colors.white)),
  //         style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1B5E3A)),
  //       ),
  //     ],
  //   );
  // }
  Widget _buildDemographicsDialog(BuildContext context) {
    double age = 20;
    double height = 160;
    double weight = 60;
    bool chronicIllness = false;
    bool onMedication = false;
    String gender = 'Male';
    double screenTime = 5;
    double physicalActivity = 3;

    return AlertDialog(
      title: const Text(
        "Complete Your Health Profile",
        style: TextStyle(
          color: Color(0xFF1B5E3A),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
      content: StatefulBuilder(
        builder: (context, setState) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Gender',
                      labelStyle: const TextStyle(color: Color(0xFF1B5E3A)),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: gender,
                        icon: const Icon(Icons.arrow_drop_down),
                        isExpanded: true,
                        items: ['Male', 'Female', 'Other']
                            .map((val) => DropdownMenuItem(value: val, child: Text(val)))
                            .toList(),
                        onChanged: (val) => setState(() => gender = val!),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _sliderField('Age', age, 10, 80, (val) => setState(() => age = val)),
                  _sliderField('Height (cm)', height, 100, 210, (val) => setState(() => height = val)),
                  _sliderField('Weight (kg)', weight, 30, 150, (val) => setState(() => weight = val)),
                  _switchField('Chronic Illness?', chronicIllness, (val) => setState(() => chronicIllness = val)),
                  _switchField('On Medication?', onMedication, (val) => setState(() => onMedication = val)),
                  _sliderField('Screen time (hrs/day)', screenTime, 0, 12, (val) => setState(() => screenTime = val)),
                  _sliderField('Physical activity (hrs/week)', physicalActivity, 0, 15, (val) => setState(() => physicalActivity = val)),
                ],
              ),
            ),
          );
        },
      ),
      actions: [
        ElevatedButton(
          onPressed: () async {
            final user = FirebaseAuth.instance.currentUser;
            await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
              'demographics': {
                'age': age.toInt(),
                'height': height.toInt(),
                'weight': weight.toInt(),
                'gender': gender,
                'chronicIllness': chronicIllness,
                'onMedication': onMedication,
                'screenTime': screenTime.toInt(),
                'physicalActivity': physicalActivity.toInt()
              }
            }, SetOptions(merge: true));
            Navigator.of(context).pop();
          },
          child: const Text("Save", style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1B5E3A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _sliderField(String label, double value, double min, double max, Function(double) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: ${value.toInt()}'),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: (max - min).toInt(),
          label: value.toInt().toString(),
          onChanged: onChanged,
          activeColor: Color(0xFF4CAF50),
        ),
      ],
    );
  }

  Widget _switchField(String label, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Color(0xFF388E3C),
        ),
      ],
    );
  }

  Widget _getSelectedPage() {
    switch (_selectedIndex) {
      case 0:
        return _buildMainContent();
      case 1:
        return Favoritepage();
      case 2:
        return Searchpage();
      case 3:
        return AvatarPage();
      case 4:
        return ViewProfilePage();
      default:
        return _buildMainContent();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1D5F3B), Color(0xFF1B5E3A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'HeartHeard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFA8D5BA), Color(0xFF1D5F3B)],
                  ),
               ),
               accountName: Text(
                 _userName ?? 'User',
                 style: const TextStyle(
                   fontSize: 20,
                   fontWeight: FontWeight.bold,
                   color: Colors.white,
                 ),
               ),
               accountEmail: Text(
                 _userEmail ?? 'Email@example.com',
                 style: const TextStyle(color: Colors.black87),
               ),
               currentAccountPicture: const CircleAvatar(
                 backgroundColor: Colors.white,
                 child: Icon(Icons.person, size: 40, color: Color(0xFF4B9B6E)),
               ),
              ),
              _buildDrawerItem(Icons.person, 'View Profile', context),
              _buildDrawerItem(Icons.bar_chart, 'View Report', context),
              ListTile(
                leading: const Icon(Icons.favorite, color: Color(0xFF1D5F3B)),
                title: const Text('Gratitude Journal'),
                onTap: () {
                  Navigator.pop(context); // Close drawer first
                  showDialog(
                    context: context,
                    builder: (context) =>  GratitudeModal(),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.format_quote, color: Color(0xFF1D5F3B)),
                title: const Text('Quote of the Day'),
                onTap: () {
                  Navigator.of(context).pop(); // Close the drawer first
                  showDialog(
                    context: context,
                    builder: (_) => QuoteModal(),
                  );
                },
              ),

              ListTile(
                leading: const Icon(Icons.air, color: Color(0xFF1D5F3B)),
                title: const Text('Breathe'),
                onTap: () {
                  Navigator.of(context).pop(); // Close the drawer first
                  showDialog(
                    context: context,
                    builder: (_) => BreathingExerciseModal(),
                  );
                },
              ),
              const Divider(color: Colors.black54),
              _buildDrawerItem(Icons.logout, 'Logout', context),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          _getSelectedPage(),
          if (_showPopup && _selectedIndex == 0)
            Positioned(
              bottom: 15,
              left: 16,
              right: 16,
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFF6BBF8A).withOpacity(0.7),
                child: ListTile(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  leading: const Icon(Icons.chat_bubble_outline,
                      color: Color(0xFF1B5E3A)),
                  title: const Text('Continue conversation',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white)),
                  subtitle: const Text('Tap to continue your last session.',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black54)),
                  trailing: IconButton(
                    icon: const Icon(Icons.arrow_forward_ios,
                        color: Color(0xFF1B5E3A)),
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const AvatarPage()));
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF1B5E3A),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ''),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 24,
              backgroundColor: Color(0xFF4B9B6E),
              child: Icon(Icons.search, color: Colors.white),
            ),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
  Widget selfCareIcon(
      BuildContext context,
      IconData icon,
      String label,
      Color gradientColor,
      Widget destinationPage,
      ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => destinationPage),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    gradientColor.withOpacity(0.8),
                    gradientColor.withOpacity(0.5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: gradientColor.withOpacity(0.3),
                    blurRadius: 6,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Icon(icon, size: 30, color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildMainContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                Text(
                  'Good Morning, ${_userName ?? 'User'}!',
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B5E3A)),
                ),
                const SizedBox(height: 8),
                const Text('Start your mental health journey now!',
                    style: TextStyle(fontSize: 16, color: Colors.black54)),
                // const SizedBox(height: 20),
                // const Text('How do you feel today?',
                //     style: TextStyle(
                //         fontSize: 20,
                //         fontWeight: FontWeight.bold,
                //         color: Color(0xFF4B9B6E))),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Divider(
            color: Colors.grey,
            thickness: 1.0,
            indent: 16.0,
            endIndent: 16.0,
          ),
          const SizedBox(height: 30),
          // Self-care Sessions horizontal scroll
          const Text(
            'Self-Care Sessions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF388E3C)),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                selfCareIcon(context, Icons.self_improvement, 'Stress', Color(0xFF66BB6A), StressExerciseScreen()),
                selfCareIcon(context, Icons.psychology_alt, 'Anxiety', Color(0xFF81C784), AnxietyScreen()),
                selfCareIcon(context, Icons.sentiment_dissatisfied, 'Depression', Color(0xFFA5D6A7), DepressionScreen()),
                selfCareIcon(context, Icons.security, 'PTSD', Color(0xFFC8E6C9), PTSDScreen()),
                selfCareIcon(context, Icons.heart_broken, 'Grief', Color(0xFFB2DFDB), GriefScreen()),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Divider(
            color: Colors.grey,
            thickness: 1.0,
            indent: 16.0,
            endIndent: 16.0,
          ),
          const SizedBox(height: 29),
          // AI Therapist section
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundImage: AssetImage('assets/images/male_avatar.jpg'),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI Therapist',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Talk to your personalized AI therapist.',
                        style: TextStyle(color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF66BB6A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const AvatarPage()));
                          // Replace with AI Therapist chat navigation
                        },
                        child: const Text('Start Conversation'),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 29),
          Divider(
            color: Colors.grey,
            thickness: 1.0,
            indent: 16.0,
            endIndent: 16.0,
          ),
          const SizedBox(height: 24),
    _buildSectionCard(
            icon: Icons.spa,
            title: 'Therapeutic Activities',
            subtitle: 'Yoga, meditation, mindfulness...',
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => TherapeuticScreen())),
          ),
          _buildSectionCard(
            icon: Icons.bar_chart,
            title: 'Daily Reports',
            subtitle: 'View your mood trends',
            onTap: () =>
                Navigator.push(context, MaterialPageRoute(builder: (_) => ReportsAnalyticsScreen())),
          ),
          _buildSectionCard(
            icon: Icons.person,
            title: 'View Profile',
            subtitle: 'See and update your details',
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => ViewProfilePage())),
          ),
          _buildSectionCard(
            icon: Icons.psychology_alt,
            title: 'Find Psychologist',
            subtitle: 'Connect with mental health professionals',
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => FindPsychologistPage())),
          ),
          _buildSectionCard(
            icon: Icons.groups,
            title: 'Community Support',
            subtitle: 'Talk with others, share experiences',
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const CommunitySupportApp())),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1B5E3A)),
      title: Text(title,
          style: const TextStyle(color: Colors.black, fontSize: 16)),
      onTap: () async {
        if (title == 'View Profile') {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => ViewProfilePage()));
        } else if (title == 'View Report') {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => ReportsAnalyticsScreen()));
        } else if (title == 'Logout') {
          bool? confirmLogout = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Confirm Logout'),
              content: const Text('Are you sure you want to log out?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Logout'),
                ),
              ],
            ),
          );

          if (confirmLogout ?? false) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.clear();
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (_) => LoginPage()));
          }
        } else {
          Navigator.pop(context);
        }
      },
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFFA8D5BA),
          child: Icon(icon, color: Color(0xFF1B5E3A)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
