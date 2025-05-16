import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'payment_state_provider.dart';
import 'subscription_screen.dart';

class GriefScreen extends StatefulWidget {
  const GriefScreen({super.key});

  @override
  _GriefScreenState createState() => _GriefScreenState();
}

class _GriefScreenState extends State<GriefScreen> {
  final List<Map<String, dynamic>> exercises = [
    {
      'title': 'Coping with Grief - Guided Talk',
      'duration': '19 mins',
      'type': 'Video',
      'icon': Icons.spa,
      'url': 'https://youtu.be/qB6KKQRQzXs?si=5Cqpx__sG3nqPreH',
      'locked': false,
    },
    {
      'title': 'Grief Healing Meditation',
      'duration': '10 mins',
      'type': 'Video',
      'icon': Icons.self_improvement,
      'locked': true,
    },
    {
      'title': 'Journaling for Grief Recovery',
      'duration': '9 mins',
      'type': 'Video',
      'icon': Icons.accessibility_new,
      'locked': true,
    },
    {
      'title': 'Creative Expression Activities',
      'duration': '5 mins',
      'type': 'Video',
      'icon': Icons.edit,
      'locked': true,
    },
    {
      'title': 'Somatic Pratice to Release Grief',
      'duration': '10 mins',
      'type': 'Video',
      'icon': Icons.spa,
      'locked': true,
    },
    {
      'title': 'Therapeutic Art Activity for Grief',
      'duration': '12 mins',
      'type': 'Video',
      'icon': Icons.edit,
      'locked': true,
    },
    {
      'title': 'Yoga for Grief',
      'duration': '27 mins',
      'type': 'Video',
      'icon': Icons.edit,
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
    final paymentState = Provider.of<PaymentStateProvider>(context, listen: false);
    final exercise = exercises[index];

    // If user has paid, treat all exercises as unlocked
    if (exercise['locked'] && !paymentState.hasPaid) {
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
    return Consumer<PaymentStateProvider>(
      builder: (context, paymentState, child) {
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
                  title: const Text('Grief Exercises',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  background: Image.asset(
                    'assets/images/flower2.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    paymentState.hasPaid
                        ? 'All exercises unlocked! Tap to begin.'
                        : 'Tap an exercise to begin. Unlock all to access the full set.',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final exercise = exercises[index];
                    // If user has paid, show all exercises as unlocked
                    final isLocked = paymentState.hasPaid ? false : exercise['locked'];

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
                        trailing: isLocked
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
      },
    );
  }
}
