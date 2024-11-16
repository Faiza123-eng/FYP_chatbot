import 'package:flutter/material.dart';
import 'package:heartheard/report_screen.dart';
import 'package:heartheard/therapeutic_screen.dart';
import 'find_psychologist_page.dart';
import 'view_profile_page.dart';
import 'avatar_page.dart';
import 'community_support.dart';

class HeartHeardApp extends StatelessWidget {
  const HeartHeardApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HeartHeard',
      theme: ThemeData(
        primaryColor: const Color(0xFF6B6EAB),
        fontFamily: 'Avenir',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key}); // Added const constructor

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'HeartHeard',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6B6EAB),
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
          color: const Color(0xFF22292E), // Darker color for a sleek look
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Color(0xFF6B6EAB),
                ),
                accountName: Text(
                  'User Name',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                accountEmail: Text('Email@example.com',
                    style: TextStyle(color: Colors.white70)),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: Color(0xFF6B6EAB),
                  ),
                ),
              ),
              _buildDrawerItem(Icons.person, 'View Profile', context),
              _buildDrawerItem(Icons.bar_chart, 'View Report', context),
              _buildDrawerItem(Icons.mood, 'Mood Check-in', context),
              _buildDrawerItem(Icons.announcement, 'Announcements', context),
              _buildDrawerItem(Icons.help, 'Help', context),
              const Divider(color: Colors.white54),
              _buildDrawerItem(Icons.logout, 'Logout', context),
            ],
          ),
        ),
      ),
      body: Container(
        color: const Color(0xFFF7F7F7),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGreetingCard(context),
            const SizedBox(height: 16),
            _buildMoodCheckSection(), // Moved to the top here
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  _buildFeatureCardsGrid(context),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF6B6EAB),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
      onTap: () {
        if (title == 'View Profile') {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ViewProfilePage()), // Navigate to ViewProfilePage
          );
        } else if (title == 'View Report') {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ReportScreen()), // Navigate to ReportScreen
          );
        } else {
          Navigator.pop(context); // Close drawer when tapped
        }
      },
    );
  }

  Widget _buildGreetingCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFF6B6EAB), Color(0xFF3A3B42)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Good Morning, John!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Start your mental health journey now!',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        const AvatarPage()), // Navigate to AvatarPage
              );
            },
            icon: const Icon(Icons.face, color: Colors.white),
            label: const Text(
              'Start Chat with Avatar',
              style: TextStyle(color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3A3B42),
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 28),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 10,
            ),
          ),

          // ElevatedButton.icon(
          //   onPressed: () {},
          //   icon: const Icon(Icons.face, color: Colors.white),
          //   label: const Text(
          //     'Start Chat with Avatar',
          //     style: TextStyle(color: Colors.white),
          //   ),
          //   style: ElevatedButton.styleFrom(
          //     backgroundColor: const Color(0xFF3A3B42),
          //     padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 28),
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(30),
          //     ),
          //     elevation: 10,
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildMoodCheckSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'How do you feel today?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF3A3B42),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildMoodIcon(Icons.sentiment_very_dissatisfied, Colors.red),
            _buildMoodIcon(Icons.sentiment_dissatisfied, Colors.orange),
            _buildMoodIcon(Icons.sentiment_neutral, Colors.yellow),
            _buildMoodIcon(Icons.sentiment_satisfied, Colors.lightGreen),
            _buildMoodIcon(Icons.sentiment_very_satisfied, Colors.green),
          ],
        ),
      ],
    );
  }

  Widget _buildMoodIcon(IconData icon, Color color) {
    return IconButton(
      icon: Icon(icon, color: color, size: 40),
      onPressed: () {
        // Handle mood selection logic here
      },
    );
  }

  Widget _buildFeatureCardsGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildFeatureCard(
          context,
          icon: Icons.self_improvement,
          text: 'Therapeutic Exercises',
          color: const Color(0xFF6B6EAB),
        ),
        _buildFeatureCard(
          context,
          icon: Icons.people,
          text: 'Community Support',
          color: const Color(0xFF3A3B42),
        ),
        _buildFeatureCard(
          context,
          icon: Icons.place,
          text: 'Find Psychologists',
          color: const Color(0xFF6B6EAB),
        ),
        _buildFeatureCard(
          context,
          icon: Icons.spa,
          text: 'Mindfulness Tips',
          color: const Color(0xFF3A3B42),
        ),
      ],
    );
  }

  Widget _buildFeatureCard(BuildContext context,
      {required IconData icon, required String text, required Color color}) {
    return GestureDetector(
      onTap: () {
        if (text == 'Therapeutic Exercises') {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    TherapeuticScreen()), // Navigate to TherapeuticPage
          );
        } else if (text == 'Find Psychologists') {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    FindPsychologistPage()), // Navigate to FindPsychologistPage
          );
        } else if (text == 'Community Support') {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    const CommunitySupportApp()), // Navigate to CommunitySupportApp
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 40),
            const SizedBox(height: 12),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
