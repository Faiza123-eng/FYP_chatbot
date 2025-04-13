import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MusicScreen extends StatelessWidget {
  const MusicScreen({super.key});

  final List<Map<String, String>> tracks = const [
    {
      'title': 'Calm Flute (Hindi)',
      'language': 'Hindi',
      'url': 'https://www.youtube.com/watch?v=hlWiI4xVXKY'
    },
    {
      'title': 'Peaceful Raga (Tamil)',
      'language': 'Tamil',
      'url': 'https://www.youtube.com/watch?v=4gKjFylmw5Y'
    },
    {
      'title': 'Healing Piano (English)',
      'language': 'English',
      'url': 'https://www.youtube.com/watch?v=2OEL4P1Rz04'
    },
    {
      'title': 'Soothing Nature (Telugu)',
      'language': 'Telugu',
      'url': 'https://www.youtube.com/watch?v=1ZYbU82GVz4'
    },
    {
      'title': 'Serene Vibes (Malayalam)',
      'language': 'Malayalam',
      'url': 'https://www.youtube.com/watch?v=V3K2riv7-Do'
    },
  ];

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soothing Music')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tracks.length,
        itemBuilder: (context, index) {
          final track = tracks[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.music_note),
              title: Text(track['title']!),
              subtitle: Text('Language: ${track['language']}'),
              trailing: const Icon(Icons.play_arrow),
              onTap: () => _launchURL(track['url']!),
            ),
          );
        },
      ),
    );
  }
}
