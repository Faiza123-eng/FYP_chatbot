import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  final List<Map<String, String>> games = const [
    {
      'title': 'Generative Art (Silk)',
      'type': 'Game',
      'duration': 'Free Play',
      'url': 'https://weavesilk.com/',
    },
    {
      'title': 'Draw with AI',
      'type': 'Game',
      'duration': 'Free Play',
      'url': 'https://quickdraw.withgoogle.com/',
    },
    {
      'title': 'Sand Simulation (Sandspiel)',
      'type': 'Game',
      'duration': 'Free Play',
      'url': 'https://sandspiel.club/',
    },
    {
      'title': 'Ambient Sounds (Soft Murmur)',
      'type': 'Music',
      'duration': 'Free Play',
      'url': 'https://asoftmurmur.com/',
    },
    {
      'title': 'Create Your Island (Neal.fun)',
      'type': 'Game',
      'duration': 'Free Play',
      'url': 'https://neal.fun/draw-your-island/',
    },
    {
      'title': 'Explore Windows (WindowSwap)',
      'type': 'Game',
      'duration': 'Free Play',
      'url': 'https://window-swap.com/',
    },
    {
      'title': 'Soothing Sand Art',
      'type': 'Game',
      'duration': 'Free Play',
      'url': 'https://thisissand.com/',
    },
    {
      'title': 'Color Therapy - Coloring Book',
      'type': 'Coloring',
      'url': 'https://play.google.com/store/apps/details?id=com.colortherapy.book'
    },
    {
      'title': 'Antistress - Relaxing Toys',
      'type': 'Fidget',
      'url': 'https://play.google.com/store/apps/details?id=com.JindoBlu.Antistress'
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
      appBar: AppBar(title: const Text('Relaxing Games')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: games.length,
        itemBuilder: (context, index) {
          final game = games[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.videogame_asset),
              title: Text(game['title']!),
              subtitle: Text('Type: ${game['type']}'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () => _launchURL(game['url']!),
            ),
          );
        },
      ),
    );
  }
}
