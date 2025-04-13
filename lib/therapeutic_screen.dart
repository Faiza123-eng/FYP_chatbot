// import 'package:flutter/material.dart';
//
// class TherapeuticScreen extends StatelessWidget {
//   const TherapeuticScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final List<Map<String, String>> exercises = [
//       {
//         'title': 'Mental Health Wellbeing',
//         'type': 'Assessment',
//         'duration': '4 min',
//         'unlocked': 'true',
//       },
//       {
//         'title': 'Identify Your Strengths',
//         'type': 'Assessment',
//         'duration': '4 min',
//         'unlocked': 'false',
//       },
//       {
//         'title': 'Prepare Your Surroundings',
//         'type': 'Bedtime Routine',
//         'duration': '5 min',
//         'unlocked': 'false',
//       },
//       {
//         'title': 'Locate Your Energy',
//         'type': 'Assessment',
//         'duration': '4 min',
//         'unlocked': 'false',
//       },
//     ];
//
//     return Scaffold(
//       backgroundColor: const Color(0xFF0E1320),
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
//             width: double.infinity,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF16B5E0), Color(0xFF4461F2)],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: Column(
//               children: [
//                 const Align(
//                   alignment: Alignment.topLeft,
//                   child: Icon(Icons.close, color: Colors.white, size: 28),
//                 ),
//                 const SizedBox(height: 40),
//                 const Text(
//                   '7 EXERCISES',
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.white70,
//                     letterSpacing: 1.2,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'Therapeutic Exercises',
//                   style: TextStyle(
//                     fontSize: 24,
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.blue,
//                     backgroundColor: Colors.white,
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(24),
//                     ),
//                   ),
//                   onPressed: () {},
//                   child: const Text(
//                     'UNLOCK ALL',
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//               itemCount: exercises.length,
//               itemBuilder: (context, index) {
//                 final item = exercises[index];
//                 final unlocked = item['unlocked'] == 'true';
//
//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 16),
//                   decoration: BoxDecoration(
//                     color: unlocked
//                         ? const Color(0xFF1A1F2C)
//                         : const Color(0xFF1A1F2C).withOpacity(0.4),
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: ListTile(
//                     contentPadding: const EdgeInsets.all(16),
//                     leading: Container(
//                       width: 50,
//                       height: 50,
//                       decoration: BoxDecoration(
//                         color: unlocked
//                             ? const Color(0xFF25B6C6)
//                             : Colors.grey.shade700,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: const Icon(
//                         Icons.person,
//                         color: Colors.white,
//                       ),
//                     ),
//                     title: Text(
//                       item['title']!,
//                       style: TextStyle(
//                         color: unlocked ? Colors.white : Colors.white54,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     subtitle: Text(
//                       '${item['type']} • ${item['duration']}',
//                       style: TextStyle(
//                         color: unlocked ? Colors.white70 : Colors.white38,
//                       ),
//                     ),
//                     trailing: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Icon(Icons.info_outline, color: Colors.white60),
//                         const SizedBox(width: 8),
//                         Icon(
//                           unlocked ? Icons.favorite_border : Icons.lock_outline,
//                           color: Colors.white60,
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//


// ignore_for_file: prefer_const_constructors


import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'music.dart';
import 'games.dart';

class TherapeuticScreen extends StatelessWidget {
  const TherapeuticScreen({super.key});

  final List<Map<String, String>> exercises = const [
    {
      'title': 'Deep Breathing Techniques',
      'type': 'Relaxation',
      'duration': '5 min',
      'url': 'https://www.youtube.com/watch?v=EYQsRBNYdPk'
    },
    {
      'title': 'Mindful Meditation',
      'type': 'Mindfulness',
      'duration': '10 min',
      'url': 'https://www.youtube.com/watch?v=inpok4MKVLM'
    },
    {
      'title': 'Progressive Muscle Relaxation',
      'type': 'Stress Relief',
      'duration': '7 min',
      'url': 'https://www.youtube.com/watch?v=1nZEdqcGVzo'
    },
    {
      'title': 'Gratitude Journaling',
      'type': 'Journaling',
      'duration': '6 min',
      'url': 'https://www.youtube.com/watch?v=oHv6vTKD6lg'
    },
    {
      'title': 'Visualization Exercise',
      'type': 'Imagination',
      'duration': '4 min',
      'url': 'https://www.youtube.com/watch?v=RVA2N6tX2cg'
    },
    {
      'title': 'Self Compassion',
      'type': 'Reflection',
      'duration': '8 min',
      'url': 'https://www.youtube.com/watch?v=IvtZBUSplr4'
    },
    {
      'title': 'Grounding Technique',
      'type': 'Anxiety Relief',
      'duration': '5 min',
      'url': 'https://www.youtube.com/watch?v=aNXKjGFUlMs'
    },
    {
      'title': 'Body Scan Meditation',
      'type': 'Relaxation',
      'duration': '9 min',
      'url': 'https://www.youtube.com/watch?v=QS2yDmWk0vs'
    },
    {
      'title': 'Releasing Emotions',
      'type': 'Healing',
      'duration': '5 min',
      'url': 'https://www.youtube.com/watch?v=nG5V3FZ0DSE'
    },
    {
      'title': 'Sleep Preparation',
      'type': 'Night Routine',
      'duration': '6 min',
      'url': 'https://www.youtube.com/watch?v=ZToicYcHIOU'
    },
    {
      'title': 'Soothing Music',
      'type': 'Audio Therapy',
      'duration': 'Varies',
      'navigateTo': 'music'
    },
    {
      'title': 'Relaxing Games',
      'type': 'Mindful Fun',
      'duration': 'Varies',
      'navigateTo': 'games'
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
    const mainGreen = Color(0xFF43A047);      // Strong green for icons, buttons
    const softGreen = Color(0xFFA6C2A5);      // Soft green for backgrounds

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/flower2.jpg',
              fit: BoxFit.cover,
            ),
          ),
          NotificationListener<ScrollNotification>(
            onNotification: (_) => true,
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 240,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 8, top: 12),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  flexibleSpace: LayoutBuilder(
                    builder: (context, constraints) {
                      final isCollapsed =
                          constraints.biggest.height <= kToolbarHeight + 50;
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          if (isCollapsed)
                            ClipRect(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  color: Colors.white.withOpacity(0.85),
                                ),
                              ),
                            ),
                          FlexibleSpaceBar(
                            titlePadding: isCollapsed
                                ? const EdgeInsets.only(left: 56, bottom: 16)
                                : const EdgeInsets.all(0),
                            title: isCollapsed
                                ? const Text(
                              'Therapeutic',
                              style: TextStyle(
                                color: mainGreen,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            )
                                : null,
                            background: Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: softGreen.withOpacity(0.5),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: const [
                                  Text(
                                    '10 EXERCISES',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white70,
                                        letterSpacing: 1.2),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Therapeutic Exercises',
                                    style: TextStyle(
                                        fontSize: 24,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 16)),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final exercise = exercises[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: softGreen.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ListTile(
                            // onTap: () => _launchURL(exercise['url']!),
                            onTap: () {
                              if (exercise.containsKey('navigateTo')) {
                                if (exercise['navigateTo'] == 'music') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const MusicScreen()),
                                  );
                                } else if (exercise['navigateTo'] == 'games') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const GamesScreen()),
                                  );
                                }
                              } else {
                                _launchURL(exercise['url']!);
                              }
                            },

                            contentPadding: const EdgeInsets.all(16),
                            leading: CircleAvatar(
                              radius: 26,
                              backgroundColor: mainGreen,
                              child: const Icon(Icons.play_arrow,
                                  color: Colors.white),
                            ),
                            title: Text(
                              exercise['title']!,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${exercise['type']} • ${exercise['duration']}',
                              style: const TextStyle(color: Colors.black54),
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios,
                                color: mainGreen),
                          ),
                        );
                      },
                      childCount: exercises.length,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
