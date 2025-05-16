import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'payment_state_provider.dart';
import 'subscription_screen.dart';

class StressExerciseScreen extends StatefulWidget {
  const StressExerciseScreen({super.key});

  @override
  State<StressExerciseScreen> createState() => _StressExerciseScreenState();
}

class _StressExerciseScreenState extends State<StressExerciseScreen> {
  final List<Map<String, dynamic>> _stressExercises = [
    {
      'title': 'Calming Breath',
      'duration': '3 mins',
      'type': 'Video',
      'icon': Icons.spa,
      'url': 'https://youtu.be/tEmt1Znux58?si=V3qxDImZlpzD4Vgo',
      'locked': false,
    },
    {
      'title': 'Progressive Relaxation',
      'duration': '6 mins',
      'type': 'Video',
      'icon': Icons.self_improvement,
      'locked': true,
    },
    {
      'title': 'Body Scan',
      'duration': '7 mins',
      'type': 'Video',
      'icon': Icons.accessibility_new,
      'locked': true,
    },
    {
      'title': 'Stress Journaling',
      'duration': '5 mins',
      'type': 'Video',
      'icon': Icons.edit,
      'locked': true,
    },
    {
      'title': 'Visualization',
      'duration': '6 mins',
      'type': 'Video',
      'icon': Icons.nature_people,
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
    final exercise = _stressExercises[index];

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
                  title: const Text('Stress Exercises', 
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
                    final exercise = _stressExercises[index];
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
                  childCount: _stressExercises.length,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
