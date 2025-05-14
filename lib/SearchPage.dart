import 'package:flutter/material.dart';
import 'package:heartheard/games.dart';
import 'package:heartheard/music.dart';
import 'therapeutic_screen.dart'; // to reuse the exercises list


class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> filtered = [];

  // Complete list of all exercises/music/games
  final List<Map<String, dynamic>> allItems = const [
    {
      'title': 'Deep Breathing Techniques',
      'type': 'Relaxation',
      'duration': '5 min',
      'url': 'https://www.youtube.com/watch?v=EYQsRBNYdPk',
      'icon': Icons.air
    },
    {
      'title': 'Mindful Meditation',
      'type': 'Mindfulness',
      'duration': '10 min',
      'url': 'https://www.youtube.com/watch?v=inpok4MKVLM',
      'icon': Icons.self_improvement
    },
    {
      'title': 'Grounding Technique',
      'type': 'Anxiety Relief',
      'duration': '5 min',
      'url': 'https://www.youtube.com/watch?v=aNXKjGFUlMs',
      'icon': Icons.spa
    },
    {
      'title': 'Body Scan Meditation',
      'type': 'Relaxation',
      'duration': '9 min',
      'url': 'https://www.youtube.com/watch?v=QS2yDmWk0vs',
      'icon': Icons.accessibility_new
    },
    {
      'title': 'Releasing Emotions',
      'type': 'Healing',
      'duration': '5 min',
      'url': 'https://www.youtube.com/watch?v=nG5V3FZ0DSE',
      'icon': Icons.favorite
    },
    {
      'title': 'Sleep Preparation',
      'type': 'Night Routine',
      'duration': '6 min',
      'url': 'https://www.youtube.com/watch?v=ZToicYcHIOU',
      'icon': Icons.bedtime
    },
    {
      'title': 'Soothing Music',
      'type': 'Audio Therapy',
      'duration': 'Varies',
      'navigateTo': 'music',
      'icon': Icons.music_note
    },
    {
      'title': 'Relaxing Games',
      'type': 'Mindful Fun',
      'duration': 'Varies',
      'navigateTo': 'games',
      'icon': Icons.videogame_asset
    },
  ];

  void _search(String keyword) {
    final lowerKeyword = keyword.toLowerCase();
    setState(() {
      filtered = allItems.where((item) {
        final title = item['title'].toString().toLowerCase();
        final type = item['type'].toString().toLowerCase();
        return title.contains(lowerKeyword) || type.contains(lowerKeyword);
      }).toList();
    });
  }

  void _navigateToItem(BuildContext context, Map<String, dynamic> item) {
    if (item['navigateTo'] == 'music') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const MusicScreen()));
    } else if (item['navigateTo'] == 'games') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const GamesScreen()));
    } else if (item['url'] != null) {
      // For YouTube videos, show dialog or redirect
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(item['title']),
          content: const Text('This exercise requires a subscription.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const mainGreen = Color(0xFF43A047);
    const softGreen = Color(0xFFB2DFDB);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: mainGreen),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Search',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: mainGreen,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _controller,
                onChanged: _search,
                decoration: InputDecoration(
                  hintText: 'Search for an exercise...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Result List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: softGreen,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFFA8D5BA),
                        child: Icon(item['icon'], color: mainGreen),
                      ),
                      title: Text(
                        item['title'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      subtitle: Text('${item['type']} • ${item['duration']}'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => _navigateToItem(context, item),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
