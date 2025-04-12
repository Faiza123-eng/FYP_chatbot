import 'package:flutter/material.dart';

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key});

  @override
  State<ViewProfilePage> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ViewProfilePage> {
  static const Color greenColor = Color(0xFF4CAF50);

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
                    title: const Text('Angelina Jolie',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Weight Management Program'),
                    trailing: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: greenColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Edit',
                          style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _infoBox('180cm', 'Height'),
                      _infoBox('65kg', 'Weight'),
                      _infoBox('22y', 'Age'),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Account Section
            _sectionCard('Account', [
              _listTile(Icons.person_outline, 'Personal Info'),
              _listTile(Icons.lock_outline, 'Privacy'),
              _listTile(Icons.history, 'Activity History'),
              _listTile(Icons.logout, 'Logout'),
            ]),
            const SizedBox(height: 16),

            // Notification
            _sectionCard('Notifications', [
              SwitchListTile(
                value: true,
                onChanged: (v) {},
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

  Widget _listTile(IconData icon, String label) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade600),
      title: Text(label),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
