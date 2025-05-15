import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class GratitudeModal extends StatefulWidget {
  @override
  _GratitudeModalState createState() => _GratitudeModalState();
}

class _GratitudeModalState extends State<GratitudeModal> {
  final TextEditingController _controller = TextEditingController();
  List<String> _entries = [];
  bool _isLoading = true;

  final String userId = FirebaseAuth.instance.currentUser!.uid;
  final String today = DateTime.now().toIso8601String().split('T')[0];

  @override
  void initState() {
    super.initState();
    _loadGratitudeList();
  }

  Future<void> _loadGratitudeList() async {
    final doc = await FirebaseFirestore.instance
        .collection('gratitude_lists')
        .doc(userId)
        .collection('entries')
        .doc(today)
        .get();

    if (doc.exists) {
      final data = doc.data();
      setState(() {
        _entries = List<String>.from(data?['list'] ?? []);
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _addEntry(String entry) async {
    setState(() => _entries.add(entry));
    await FirebaseFirestore.instance
        .collection('gratitude_lists')
        .doc(userId)
        .collection('entries')
        .doc(today)
        .set({'list': _entries});
    _controller.clear();
  }

  Future<void> _deleteEntry(int index) async {
    setState(() => _entries.removeAt(index));
    await FirebaseFirestore.instance
        .collection('gratitude_lists')
        .doc(userId)
        .collection('entries')
        .doc(today)
        .set({'list': _entries});
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.75,
            decoration: BoxDecoration(
              color: const Color(0xFFF9F3E7).withOpacity(0.85), // parchment style
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.brown.shade200, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.shade100,
                  blurRadius: 10,
                  offset: const Offset(4, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Text(
                    'My Gratitude Journal',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown.shade700,
                      fontFamily: 'Georgia',
                    ),
                  ),
                ),
                const Divider(thickness: 1.2),
                Expanded(
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _entries.isEmpty
                      ? Center(
                    child: Text(
                      'No entries yet. Start your gratitude today!',
                      style: TextStyle(
                        color: Colors.brown.shade600,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  )
                      : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _entries.length,
                    itemBuilder: (context, index) => Card(
                      elevation: 2,
                      color: Colors.brown.shade50.withOpacity(0.8),
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text(
                          _entries[index],
                          style: const TextStyle(fontSize: 16),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => _deleteEntry(index),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                  color: Colors.white.withOpacity(0.7),
                  child: Column(
                    children: [
                      TextField(
                        controller: _controller,
                        maxLines: null,
                        decoration: InputDecoration(
                          hintText: 'Write something you’re grateful for...',
                          filled: true,
                          fillColor: Colors.brown.shade50,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.brown.shade400,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          icon: const Icon(Icons.add),
                          label: const Text('Add to Journal'),
                          onPressed: () {
                            if (_controller.text.trim().isNotEmpty) {
                              _addEntry(_controller.text.trim());
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
