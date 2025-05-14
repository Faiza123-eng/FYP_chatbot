// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'music.dart';
// import 'games.dart';
//
// class TherapeuticScreen extends StatelessWidget {
//   const TherapeuticScreen({super.key});
//
//   final List<Map<String, String>> exercises = const [
//     {
//       'title': 'Deep Breathing Techniques',
//       'type': 'Relaxation',
//       'duration': '5 min',
//       'url': 'https://www.youtube.com/watch?v=EYQsRBNYdPk'
//     },
//     {
//       'title': 'Mindful Meditation',
//       'type': 'Mindfulness',
//       'duration': '10 min',
//       'url': 'https://www.youtube.com/watch?v=inpok4MKVLM'
//     },
//     {
//       'title': 'Progressive Muscle Relaxation',
//       'type': 'Stress Relief',
//       'duration': '7 min',
//       'url': 'https://www.youtube.com/watch?v=1nZEdqcGVzo'
//     },
//     {
//       'title': 'Gratitude Journaling',
//       'type': 'Journaling',
//       'duration': '6 min',
//       'url': 'https://www.youtube.com/watch?v=oHv6vTKD6lg'
//     },
//     {
//       'title': 'Visualization Exercise',
//       'type': 'Imagination',
//       'duration': '4 min',
//       'url': 'https://www.youtube.com/watch?v=RVA2N6tX2cg'
//     },
//     {
//       'title': 'Self Compassion',
//       'type': 'Reflection',
//       'duration': '8 min',
//       'url': 'https://www.youtube.com/watch?v=IvtZBUSplr4'
//     },
//     {
//       'title': 'Grounding Technique',
//       'type': 'Anxiety Relief',
//       'duration': '5 min',
//       'url': 'https://www.youtube.com/watch?v=aNXKjGFUlMs'
//     },
//     {
//       'title': 'Body Scan Meditation',
//       'type': 'Relaxation',
//       'duration': '9 min',
//       'url': 'https://www.youtube.com/watch?v=QS2yDmWk0vs'
//     },
//     {
//       'title': 'Releasing Emotions',
//       'type': 'Healing',
//       'duration': '5 min',
//       'url': 'https://www.youtube.com/watch?v=nG5V3FZ0DSE'
//     },
//     {
//       'title': 'Sleep Preparation',
//       'type': 'Night Routine',
//       'duration': '6 min',
//       'url': 'https://www.youtube.com/watch?v=ZToicYcHIOU'
//     },
//     {
//       'title': 'Soothing Music',
//       'type': 'Audio Therapy',
//       'duration': 'Varies',
//       'navigateTo': 'music'
//     },
//     {
//       'title': 'Relaxing Games',
//       'type': 'Mindful Fun',
//       'duration': 'Varies',
//       'navigateTo': 'games'
//     },
//   ];
//
//   void _launchURL(String url) async {
//     final uri = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     const mainGreen = Color(0xFF43A047);      // Strong green for icons, buttons
//     const softGreen = Color(0xFFA6C2A5);      // Soft green for backgrounds
//
//     return Scaffold(
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Image.asset(
//               'assets/images/flower2.jpg',
//               fit: BoxFit.cover,
//             ),
//           ),
//           NotificationListener<ScrollNotification>(
//             onNotification: (_) => true,
//             child: CustomScrollView(
//               slivers: [
//                 SliverAppBar(
//                   expandedHeight: 240,
//                   pinned: true,
//                   backgroundColor: Colors.transparent,
//                   leading: Padding(
//                     padding: const EdgeInsets.only(left: 8, top: 12),
//                     child: IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.black),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                   ),
//                   flexibleSpace: LayoutBuilder(
//                     builder: (context, constraints) {
//                       final isCollapsed =
//                           constraints.biggest.height <= kToolbarHeight + 50;
//                       return Stack(
//                         fit: StackFit.expand,
//                         children: [
//                           if (isCollapsed)
//                             ClipRect(
//                               child: BackdropFilter(
//                                 filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//                                 child: Container(
//                                   color: Colors.white.withOpacity(0.85),
//                                 ),
//                               ),
//                             ),
//                           FlexibleSpaceBar(
//                             titlePadding: isCollapsed
//                                 ? const EdgeInsets.only(left: 56, bottom: 16)
//                                 : const EdgeInsets.all(0),
//                             title: isCollapsed
//                                 ? const Text(
//                               'Therapeutic',
//                               style: TextStyle(
//                                 color: mainGreen,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 20,
//                               ),
//                             )
//                                 : null,
//                             background: Container(
//                               padding: const EdgeInsets.all(24),
//                               decoration: BoxDecoration(
//                                 color: softGreen.withOpacity(0.5),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: const [
//                                   Text(
//                                     '10 EXERCISES',
//                                     style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.white70,
//                                         letterSpacing: 1.2),
//                                   ),
//                                   SizedBox(height: 8),
//                                   Text(
//                                     'Therapeutic Exercises',
//                                     style: TextStyle(
//                                         fontSize: 24,
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//                 SliverToBoxAdapter(child: SizedBox(height: 16)),
//                 SliverPadding(
//                   padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//                   sliver: SliverList(
//                     delegate: SliverChildBuilderDelegate(
//                           (context, index) {
//                         final exercise = exercises[index];
//                         return Container(
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(16),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: softGreen.withOpacity(0.2),
//                                 blurRadius: 8,
//                                 offset: const Offset(0, 4),
//                               ),
//                             ],
//                           ),
//                           child: ListTile(
//                             // onTap: () => _launchURL(exercise['url']!),
//                             onTap: () {
//                               if (exercise.containsKey('navigateTo')) {
//                                 if (exercise['navigateTo'] == 'music') {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(builder: (_) => const MusicScreen()),
//                                   );
//                                 } else if (exercise['navigateTo'] == 'games') {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(builder: (_) => const GamesScreen()),
//                                   );
//                                 }
//                               } else {
//                                 _launchURL(exercise['url']!);
//                               }
//                             },
//
//                             contentPadding: const EdgeInsets.all(16),
//                             leading: CircleAvatar(
//                               radius: 26,
//                               backgroundColor: mainGreen,
//                               child: const Icon(Icons.play_arrow,
//                                   color: Colors.white),
//                             ),
//                             title: Text(
//                               exercise['title']!,
//                               style: const TextStyle(
//                                 color: Colors.black87,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             subtitle: Text(
//                               '${exercise['type']} • ${exercise['duration']}',
//                               style: const TextStyle(color: Colors.black54),
//                             ),
//                             trailing: const Icon(Icons.arrow_forward_ios,
//                                 color: mainGreen),
//                           ),
//                         );
//                       },
//                       childCount: exercises.length,
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
//
//

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'favorites_provider.dart';
import 'music.dart';
import 'games.dart';
import 'subscription_screen.dart';
import 'package:provider/provider.dart';

class TherapeuticScreen extends StatelessWidget {
   TherapeuticScreen({super.key});

  final List<Map<String, dynamic>> exercises = const [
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



  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _redirectToSubscription(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SubscriptionScreen()),
    );
  }

  void _showLockedModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.white.withOpacity(0.95),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline, size: 48, color: Color(0xFF43A047)),
              const SizedBox(height: 16),
              const Text(
                'Unlock to Access All Exercises',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF43A047),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Subscribe now to gain full access to therapeutic exercises, audio tools, and more.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // close dialog
                  _redirectToSubscription(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF43A047),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Subscribe'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const mainGreen = Color(0xFF43A047);
    const softGreen = Color(0xFFA6C2A5);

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
                                    'THERAPY',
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
                        final favoritesProvider = Provider.of<FavoritesProvider>(context);
                        final isFavorite = favoritesProvider.isFavorite(exercise);
                        final isMusic = exercise['navigateTo'] == 'music';
                        final isGames = exercise['navigateTo'] == 'games';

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
                            onTap: () {
                              if (isMusic) {
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (_) => const MusicScreen()));
                              } else if (isGames) {
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (_) => const GamesScreen()));
                              } else {
                                _showLockedModal(context);
                              }
                            },
                            contentPadding: const EdgeInsets.all(16),
                            leading: CircleAvatar(
                              radius: 26,
                              backgroundColor: mainGreen,
                              child: Icon(
                                exercise['icon'] ??Icons.lock,
                                color: Colors.white,
                                size: 26,
                              ),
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
                            // trailing: Icon(
                            //   isMusic || isGames
                            //       ? Icons.arrow_forward_ios
                            //       : Icons.lock_outline,
                            //   color: mainGreen,
                            // ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    isFavorite ? Icons.favorite : Icons.favorite_border,
                                    color: isFavorite ? Colors.red : mainGreen,
                                  ),
                                  onPressed: () {
                                    favoritesProvider.toggleFavorite(exercise);
                                  },
                                ),
                                Icon(
                                  isMusic || isGames ? Icons.arrow_forward_ios : Icons.lock_outline,
                                  color: mainGreen,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      childCount: exercises.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
