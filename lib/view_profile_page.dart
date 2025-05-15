import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'edit_personal_info_page.dart'; // Keeping the import as it exists
import 'faq_screen.dart'; // Make sure this import points to your FAQScreen file
import 'login.dart'; // Import your LoginPage

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key});

  @override
  State<ViewProfilePage> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ViewProfilePage> {
  static const Color greenColor = Color(0xFF4CAF50);
  String userName = '';
  String userEmail = '';
  bool notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
    _loadNotificationPreference();
  }

  Future<void> _fetchUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      setState(() {
        userEmail = user.email ?? '';
      });

      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (doc.exists) {
        setState(() {
          userName = doc.data()?['name'] ?? 'User';
        });
      }
    }
  }

  Future<void> _loadNotificationPreference() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notificationsEnabled = prefs.getBool('notificationsEnabled') ?? true;
    });
  }

  Future<void> _toggleNotification(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notificationsEnabled', value);
    setState(() {
      notificationsEnabled = value;
    });
  }

  void _navigateToEditPersonalInfo() {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => EditPersonalInfoPage(
        initialName: userName,
        initialEmail: userEmail,
      ),
    )).then((_) => _fetchUserData());
  }

  void _navigateToFAQ() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FAQScreen()),
    );
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
    );
  }

  Widget _listTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade600),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // Show a message when the tile is tapped
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title clicked')),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.more_horiz, color: Colors.black),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: greenColor.withOpacity(0.5)),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: greenColor,
                      radius: 30,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(userName.isEmpty ? 'Loading...' : userName,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    // subtitle: const Text('Weight Management Program'),
                    trailing: GestureDetector(
                      onTap: _navigateToEditPersonalInfo,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: greenColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('Edit',
                            style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  // children: [
                  //   _infoBox('180cm', 'Height'),
                  //   _infoBox('65kg', 'Weight'),
                  //   _infoBox('22y', 'Age'),
                  //   ],
                  // )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Account Section
            _sectionCard('Account', [
              ListTile(
                leading: Icon(Icons.person_outline, color: Colors.grey.shade600),
                title: const Text('Personal Info'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: _navigateToEditPersonalInfo,
              ),
              ListTile(
                leading: Icon(Icons.question_answer_outlined, color: Colors.grey.shade600),
                title: const Text('FAQs'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: _navigateToFAQ,
              ),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.grey.shade600),
                title: const Text('Logout'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: _logout,
              ),
            ]),
            const SizedBox(height: 16),

            // Notification
            _sectionCard('Notifications', [
              SwitchListTile(
                value: notificationsEnabled,
                onChanged: _toggleNotification,
                title: const Text('App Notifications'),
                activeColor: greenColor,
              )
            ]),
            const SizedBox(height: 16),

            // Others
            _sectionCard('Others', [
              _listTile(Icons.support_agent, 'Contact Us'),
              _listTile(Icons.description_outlined, 'Privacy Policy'),
              _listTile(Icons.info_outline, 'About App'),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _infoBox(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: greenColor.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _sectionCard(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: greenColor.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(title,
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          ...children,
        ],
      ),
    );
  }
}