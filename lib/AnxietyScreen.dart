import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'subscription_screen.dart';

class AnxietyScreen extends StatefulWidget {
  const AnxietyScreen({super.key});

  @override
  _AnxietyScreenState createState() => _AnxietyScreenState();
}

class _AnxietyScreenState extends State<AnxietyScreen> {

  // List of exercises for Anxiety (similar to StressScreen)
  final List<Map<String, dynamic>> exercises = [
    {
      'title': 'Guided Breathing Exercises for Anxiety',
      'duration': '10 mins',
      'type': 'Video',
      'icon': Icons.spa,
      'url': 'https://youtu.be/LiUnFJ8P4gM?si=a8Kr-l8SaySaH1qM',
      'locked': false,
    },
    {
      'title': 'Progressive Muscle Relaxation',
      'duration': '12 mins',
      'type': 'Video',
      'icon': Icons.self_improvement,
      'locked': true,
    },
    {
      'title': 'Meditation for Anxiety',
      'duration': '8 mins',
      'type': 'Video',
      'icon': Icons.accessibility_new,
      'locked': true,
    },

    {
      'title': 'Grounding Exercise',
      'duration': '5 mins',
      'type': 'Video',
      'icon': Icons.edit,
      'locked': true,
    },
    {
      'title': '54321 Method',
      'duration': '6 mins',
      'type': 'Video',
      'icon': Icons.spa,
      'locked': true,
    },

  ];

  void _showLockedPrompt() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Unlock to View All Exercises'),
        content: const Text('Subscribe to access all stress relief exercises.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Later'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SubscriptionScreen()),
              );
            },
            child: const Text('Subscribe'),
          ),
        ],
      ),
    );
  }

  void _launchExercise(int index) async {
    final exercise = exercises[index];

    if (exercise['locked']) {
      _showLockedPrompt();
    } else {
      final url = Uri.parse(exercise['url']);
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the video.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
              title: const Text('Anxiety Exercises', style: TextStyle(color: Colors.white, fontSize: 20,fontWeight: FontWeight.bold)),
              background: Image.asset(
                'assets/images/flower2.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(16),
              child: const Text(
                'Tap an exercise to begin. Unlock all to access the full set.',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final exercise = exercises[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 4,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade100,
                      child: Icon(exercise['icon'], color: Colors.green),
                    ),
                    title: Text(exercise['title']),
                    subtitle: Text('${exercise['type']} • ${exercise['duration']}'),
                    trailing: exercise['locked']
                        ? const Icon(Icons.lock, color: Colors.grey)
                        : const Icon(Icons.play_arrow, color: Colors.green),
                    onTap: () => _launchExercise(index),
                  ),
                );
              },
              childCount: exercises.length,
            ),
          ),
        ],
      ),
    );
  }
}