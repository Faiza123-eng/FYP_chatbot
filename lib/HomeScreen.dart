import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'therapeutic_screen.dart';
import 'report_screen.dart';
import 'avatar_page.dart';
import 'view_profile_page.dart';
import 'find_psychologist_page.dart';
import 'community_support.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedMood;
  bool _showPopup = true;
  final ScrollController _scrollController = ScrollController();

  Future<void> _saveMood(String mood) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedMood', mood);
    setState(() {
      _selectedMood = mood;
    });
  }

  Future<void> _loadMood() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedMood = prefs.getString('selectedMood');
    });
  }

  final List<Map<String, dynamic>> moods = [
    {'label': 'Happy', 'icon': Icons.sentiment_satisfied_alt},
    {'label': 'Sad', 'icon': Icons.sentiment_dissatisfied},
    {'label': 'Angry', 'icon': Icons.sentiment_very_dissatisfied},
    {'label': 'Calm', 'icon': Icons.self_improvement},
    {'label': 'Confused', 'icon': Icons.sentiment_neutral},
    {'label': 'Anxious', 'icon': Icons.mood_bad},
    {'label': 'Excited', 'icon': Icons.emoji_emotions},
    {'label': 'Tired', 'icon': Icons.bedtime},
    {'label': 'Lonely', 'icon': Icons.person_outline},
  ];

  @override
  void initState() {
    super.initState();
    _loadMood();
    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
        setState(() => _showPopup = false);
      } else if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
        setState(() => _showPopup = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // KEEP WHITE BG
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFA8D5BA), Color(0xFF1B5E3A)],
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
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFA8D5BA), Color(0xFF4B9B6E)],
                  ),
                ),
                accountName: Text(
                  'User Name',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                accountEmail: Text('Email@example.com',
                    style: TextStyle(color: Colors.black87)),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: Color(0xFF4B9B6E),
                  ),
                ),
              ),
              _buildDrawerItem(Icons.person, 'View Profile', context),
              _buildDrawerItem(Icons.bar_chart, 'View Report', context),
              _buildDrawerItem(Icons.mood, 'Mood Check-in', context),
              _buildDrawerItem(Icons.announcement, 'Announcements', context),
              _buildDrawerItem(Icons.help, 'Help', context),
              const Divider(color: Colors.black54),
              _buildDrawerItem(Icons.logout, 'Logout', context),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: (_) => true,
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: const [
                        Text(
                          'Good Morning, John!',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E3A),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Start your mental health journey now!',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'How do you feel today?',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4B9B6E),
                          ),
                        ),
                        SizedBox(height: 8),
                      ],
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: moods.map((mood) {
                        final isSelected = _selectedMood == mood['label'];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: GestureDetector(
                            onTap: () => _saveMood(mood['label']),
                            child: Column(
                              children: [
                                const SizedBox(height: 10),
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: isSelected
                                            ? const Color(0xFF6BBF8A).withOpacity(0.4)
                                            : Colors.black26,
                                        blurRadius: isSelected ? 12 : 6,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                    gradient: RadialGradient(
                                      colors: isSelected
                                          ? [Color(0xFFA8D5BA), Color(0xFF4B9B6E)]
                                          : [Colors.grey.shade300, Colors.grey.shade400],
                                    ),
                                  ),
                                  child: CircleAvatar(
                                    radius: 25,
                                    backgroundColor: Colors.transparent,
                                    child: Icon(
                                      mood['icon'],
                                      color: isSelected ? Colors.white : Color(0xFF1B5E3A),
                                      size: 45,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  mood['label'],
                                  style: TextStyle(
                                    color: isSelected
                                        ? Color(0xFF1B5E3A)
                                        : Colors.grey.shade800,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildSectionCard(
                    icon: Icons.spa,
                    title: 'Therapeutic Activities',
                    subtitle: 'Yoga, meditation, mindfulness...',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TherapeuticScreen()),
                    ),
                  ),
                  _buildSectionCard(
                    icon: Icons.bar_chart,
                    title: 'Daily Reports',
                    subtitle: 'View your mood trends',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ReportScreen()),
                    ),
                  ),
                  _buildSectionCard(
                    icon: Icons.person,
                    title: 'View Profile',
                    subtitle: 'See and update your details',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) =>  ViewProfilePage()),
                    ),
                  ),
                  _buildSectionCard(
                    icon: Icons.psychology_alt,
                    title: 'Find Psychologist',
                    subtitle: 'Connect with mental health professionals',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FindPsychologistPage()),
                    ),
                  ),
                  _buildSectionCard(
                    icon: Icons.groups,
                    title: 'Community Support',
                    subtitle: 'Talk with others, share experiences',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CommunitySupportApp()),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          if (_showPopup)
            Positioned(
              bottom: 15,
              left: 16,
              right: 16,
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFF6BBF8A).withOpacity(0.7),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  leading: const Icon(Icons.chat_bubble_outline, color: Color(0xFF1B5E3A)),
                  title: const Text(
                    'Continue conversation',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  subtitle: const Text(
                    'Tap to continue your last session.',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, color: Color(0xFF1B5E3A)),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AvatarPage()),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6BBF8A), Color(0xFF1B5E3A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
              BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1B5E3A)),
      title:  Text(
        title,
        style: TextStyle(color: Colors.black, fontSize: 16),
      ),
      onTap: () {
        if (title == 'View Profile') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ViewProfilePage()),
          );
        } else if (title == 'View Report') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ReportScreen()),
          );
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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