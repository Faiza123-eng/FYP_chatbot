
import 'dart:typed_data';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:intl/intl.dart'; // add this to pubspec.yaml if not already


class CommunitySupportApp extends StatelessWidget {
  const CommunitySupportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      // appBar: AppBar(
      //   title: const Text(
      //     'Create Your Support Template',
      //     style: TextStyle(color: Colors.white),
      //   ),
      //   backgroundColor: const Color(0xFF6B6EAB),
      //   centerTitle: true,
      //   elevation: 5,
      // ),
      body: TemplateCreationPage(),
    );
  }
}

// Rest of your TemplateCreationPage code...


class TemplateCreationPage extends StatefulWidget {
  const TemplateCreationPage({super.key});

  @override
  TemplateCreationPageState createState() => TemplateCreationPageState();
}

class TemplateCreationPageState extends State<TemplateCreationPage> {
  final GlobalKey _previewKey = GlobalKey();
  Color _selectedBackgroundColor = const Color(0xFFF7F7F7);
  Color _textColor = Colors.white;
  String _selectedFont = 'Roboto';
  String _inputText = "Your Custom Text Here";
  String _selectedEmoji = "🙂";

  final List<Color> backgroundColors = [
    const Color(0xFFF7F7F7),
    const Color(0xFF6B6EAB),
    const Color(0xFF3A3B42),
    Colors.pink.shade100,
    Colors.yellow.shade100,
    Colors.blue.shade100,
    Colors.green.shade100,
  ];

  final List<Color> textColors = [
    Colors.white,
    Colors.black,
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
  ];

  final List<String> emojis = ["🙂", "😊", "😇", "💪", "🌈", "❤️", "🌻"];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Create Your Support Template',
          style: TextStyle(color: Colors.white, fontFamily: 'Sora', fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6B6EAB),
        centerTitle: true,
        elevation: 5,
      ),
      body: Column(
        children: [
          // Fixed Template Preview with border and more vertical space
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: RepaintBoundary(
              key: _previewKey,
              child: Container(
                height: 250.0,
                decoration: BoxDecoration(
                  color: _selectedBackgroundColor,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: const Color(0xFF6B6EAB), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "$_selectedEmoji $_inputText",
                      style: TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                        color: _textColor,
                        fontFamily: _selectedFont,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Scrollable Customization Options
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: _buildSectionHeader("Customize Your Template"),
                    ),
                    const SizedBox(height: 10),
                    _buildRoundedCard(
                      icon: Icons.format_paint,
                      label: "Select Background Color",
                      child: _buildColorSelector(backgroundColors, (color) {
                        setState(() {
                          _selectedBackgroundColor = color;
                        });
                      }),
                    ),
                    _buildRoundedCard(
                      icon: Icons.color_lens,
                      label: "Select Text Color",
                      child: _buildColorSelector(textColors, (color) {
                        setState(() {
                          _textColor = color;
                        });
                      }),
                    ),
                    _buildRoundedCard(
                      icon: Icons.font_download,
                      label: "Select Font Style",
                      child: _buildFontSelector(),
                    ),
                    _buildRoundedCard(
                      icon: Icons.text_fields,
                      label: "Enter Your Text",
                      child: _buildTextInput(),
                    ),
                    _buildRoundedCard(
                      icon: Icons.emoji_emotions,
                      label: "Select Emoji/Icon",
                      child: _buildEmojiPicker(),
                    ),
                    const SizedBox(height: 20),
                    // Centered Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildActionButton(
                          onPressed: () {
                            // Add sharing functionality here
                          },
                          icon: Icons.share,
                          label: 'Share Template',
                          tooltip: 'Share this template with others',
                        ),
                        _buildActionButton(
                          onPressed: _downloadTemplate,
                          icon: Icons.download,
                          label: 'Download Template',
                          tooltip: 'Download this template as an image',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildSectionHeader(String title) {
  //   return Text(
  //     title,
  //     style: const TextStyle(
  //       fontSize: 22.0,
  //       color: Color(0xFF3A3B42),
  //       fontWeight: FontWeight.bold,
  //     ),
  //     textAlign: TextAlign.center, // Centered heading
  //   );
  // }
  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 22.0,
        color: Color(0xFF6B6EAB), // Change text color to purple
        fontWeight: FontWeight.bold,
        fontFamily: 'Sora',
      ),
      textAlign: TextAlign.center,
    );
  }


  Widget _buildRoundedCard({
    required IconData icon,
    required String label,
    required Widget child,
  }) {
    return Card(
      color: const Color(0xFFE0E0E0), // Updated to a neutral soft gray color
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF6B6EAB)),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 18.0,
                    color: Color(0xFF6B6EAB),
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Sora',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildColorSelector(List<Color> colors, ValueChanged<Color> onColorSelected) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: colors.map((color) {
          return GestureDetector(
            onTap: () => onColorSelected(color),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black12),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFontSelector() {
    return DropdownButton<String>(
      value: _selectedFont,
      items: <String>['Roboto', 'Arial', 'Times New Roman']
          .map((String font) {
        return DropdownMenuItem<String>(
          value: font,
          child: Text(font),
        );
      }).toList(),
      onChanged: (String? newFont) {
        setState(() {
          _selectedFont = newFont!;
        });
      },
    );
  }

  Widget _buildTextInput() {
    return TextField(
      decoration: InputDecoration(
        labelText: "Enter your text",
        labelStyle: const TextStyle(color: Color(0xFF3A3B42)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Color(0xFF6B6EAB)),
        ),
      ),
      onChanged: (text) {
        setState(() {
          _inputText = text;
        });
      },
    );
  }

  Widget _buildEmojiPicker() {
    return DropdownButton<String>(
      value: _selectedEmoji,
      items: emojis.map((String emoji) {
        return DropdownMenuItem<String>(
          value: emoji,
          child: Text(emoji, style: const TextStyle(fontSize: 24, fontFamily: 'Sora')),
        );
      }).toList(),
      onChanged: (String? newEmoji) {
        setState(() {
          _selectedEmoji = newEmoji!;
        });
      },
    );
  }

  // Widget _buildActionButton({
  //   required VoidCallback onPressed,
  //   required IconData icon,
  //   required String label,
  //   required String tooltip,
  // }) {
  //   return Tooltip(
  //     message: tooltip,
  //     child: ElevatedButton(
  //       onPressed: onPressed,
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: const Color(0xFF6B6EAB),
  //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  //         textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
  //       ),
  //       child: Row(
  //         mainAxisSize: MainAxisSize.min,
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Icon(icon, color: Colors.white, size: 24),
  //           const SizedBox(width: 8),
  //           Text(label),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildActionButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6B6EAB),
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0), // Adjust padding
          alignment: Alignment.center, // Center content within the button
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 24,),
            const SizedBox(width: 8),
            // Text(label,  ),
            Text(
              label,
              style: const TextStyle(fontFamily: 'Sora', color: Colors.white),  // Added font family here
            ),

          ],
        ),
      ),
    );
  }
  // Future<void> _downloadTemplate() async {
  //   try {
  //     RenderRepaintBoundary boundary = _previewKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
  //     ui.Image image = await boundary.toImage(pixelRatio: 3.0);
  //     ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  //     Uint8List pngBytes = byteData!.buffer.asUint8List();
  //
  //     // Request storage permission
  //     final status = await Permission.storage.request();
  //     if (status.isGranted) {
  //       final directory = await getExternalStorageDirectory();
  //       final path = '${directory!.path}/template_${DateTime.now().millisecondsSinceEpoch}.png';
  //       final file = File(path);
  //       await file.writeAsBytes(pngBytes);
  //
  //       if (!mounted) return;
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Template saved to $path")),
  //       );
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text("Storage permission denied")),
  //       );
  //     }
  //   } catch (e) {
  //     debugPrint("Error downloading template: $e");
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("Download failed. Try again.")),
  //     );
  //   }
  // }
  Future<void> _downloadTemplate() async {
    try {
      RenderRepaintBoundary boundary = _previewKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final status = await Permission.storage.request();
      if (status.isGranted) {
        final now = DateTime.now();
        final formatter = DateFormat('yyyyMMdd_HHmmss');
        final fileName = "template_${formatter.format(now)}.png";

        final directory = Directory('/storage/emulated/0/Pictures');
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }

        final filePath = "${directory.path}/$fileName";
        final file = File(filePath);
        await file.writeAsBytes(pngBytes);

        // Let MediaScanner know there's a new file
        final result = await Process.run('am', ['broadcast', '-a', 'android.intent.action.MEDIA_SCANNER_SCAN_FILE', '-d', 'file://$filePath']);
        debugPrint(result.stdout);

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Template saved to Gallery")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Storage permission denied")),
        );
      }
    } catch (e) {
      debugPrint("Download error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Download failed. Try again on real device.")),
      );
    }
  }



}