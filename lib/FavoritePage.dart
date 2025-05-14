import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'favorites_provider.dart';
import 'HomeScreen.dart'; // Make sure this is imported

class Favoritepage extends StatelessWidget {
  const Favoritepage({super.key});

  @override
  Widget build(BuildContext context) {
    const mainGreen = Color(0xFF43A047);
    const softGreen = Color(0xFFA6C2A5);

    final favoriteExercises = context.watch<FavoritesProvider>().favorites;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: mainGreen, size: 28),
                    onPressed: () {
                      // Navigate to HomeScreen instead of popping to Login
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                      );
                    },
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'My Favorites',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: mainGreen,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48), // For symmetry with back button
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Favorite List
            Expanded(
              child: favoriteExercises.isEmpty
                  ? const Center(
                child: Text(
                  'No favorites yet.',
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                itemCount: favoriteExercises.length,
                itemBuilder: (context, index) {
                  final exercise = favoriteExercises[index];
                  return   Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                        color: const Color(0xFFF4F4F4),
                        borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: const Color(0xFFA8D5BA), // soft green avatar
                        child: Icon(
                          exercise['icon'] ?? Icons.favorite,
                          color: const Color(0xFF1B5E3A), // deep green icon
                        ),
                      ),
                      title: Text(
                        exercise['title'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      subtitle: Text(
                        '${exercise['type']} • ${exercise['duration']}',
                        style: const TextStyle(color: Colors.black54),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () {
                          context.read<FavoritesProvider>().toggleFavorite(exercise);
                        },
                      ),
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
