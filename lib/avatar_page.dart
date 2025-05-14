import 'package:flutter/material.dart';
import 'package:heartheard/HomeScreen.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import 'dart:math';
import 'package:uuid/uuid.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AvatarPage extends StatefulWidget {
  const AvatarPage({super.key});

  @override
  AvatarPageState createState() => AvatarPageState();
}

class AvatarPageState extends State<AvatarPage> with SingleTickerProviderStateMixin {
  bool is3DMode = false;
  String selectedAvatar = 'default';
  List<String> chatMessages = [];
  bool isTyping = false;
  bool isConnecting = false;
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _apiUrlController = TextEditingController();

  // API URL with a default value
  String apiUrl = "https://ef9d-35-221-52-132.ngrok-free.app/chat";

  // For session tracking - generate random UUID instead of timestamp
  final String sessionId = const Uuid().v4();

  final Color green = const Color(0xFF1B5E3A);
  final Color blue = const Color(0xFF4A90E2);

  // Speech to text and text to speech variables
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _transcribedText = '';
  bool shouldReadAloud = false;
  final FlutterTts flutterTts = FlutterTts();

  // Added animation controller for avatar
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();

    // Add initial welcome message
    addChatMessage("Hello! I'm here to support you. What's on your mind today?", false);

    // Load saved API URL if available
    _loadApiUrl();

    // Debug print the session ID
    print("Generated session ID: $sessionId");

    // Initialize TTS
    _initTts();

    // Initialize animation for avatar
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    )..addListener(() {
      setState(() {});
    });

    _animationController.repeat(reverse: true);
  }

  Future<void> _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
  }

  @override
  void dispose() {
    _animationController.dispose();
    flutterTts.stop();

    // End the conversation when leaving the page
    endConversation();

    super.dispose();
  }

  // Load saved API URL from SharedPreferences
  Future<void> _loadApiUrl() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      apiUrl = prefs.getString('apiUrl') ?? apiUrl;
      _apiUrlController.text = apiUrl.replaceAll('/chat', '');
    });
  }

  // Save API URL to SharedPreferences
  Future<void> _saveApiUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('apiUrl', url);
  }

  void selectAvatar(String avatar) {
    setState(() {
      selectedAvatar = avatar;
    });
  }

  void addChatMessage(String message, bool isFromUser) {
    setState(() {
      // Add the message with a flag indicating if it's from the user or bot
      chatMessages.insert(0, isFromUser ? "You: $message" : "Bot: $message");
    });

    // If this is a bot message and read aloud is enabled, speak it
    if (!isFromUser && shouldReadAloud) {
      flutterTts.speak(message);
      shouldReadAloud = false;
    }
  }

  // Function to update API URL
  void _updateApiUrl() {
    String baseUrl = _apiUrlController.text.trim();
    // Ensure URL ends with /chat
    if (!baseUrl.endsWith('/chat')) {
      if (!baseUrl.endsWith('/')) {
        baseUrl = '$baseUrl/';
      }
      baseUrl = '${baseUrl}chat';
    }

    setState(() {
      apiUrl = baseUrl;
    });
    _saveApiUrl(apiUrl);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('API URL updated to: $apiUrl')),
    );
  }

  // Updated speech to text functionality
  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (result) {
            setState(() {
              _transcribedText = result.recognizedWords;
              _messageController.text = _transcribedText;
            });

            // When speech is confidently recognized, stop listening and send message
            if (result.finalResult && _transcribedText.isNotEmpty) {
              _speech.stop();
              setState(() => _isListening = false);
              shouldReadAloud = true; // Enable reading the response aloud
              sendMessage(_transcribedText);
            }
          },
        );
      }
    } else {
      _speech.stop();
      setState(() => _isListening = false);
      if (_transcribedText.isNotEmpty) {
        shouldReadAloud = true; // Enable reading the response aloud
        sendMessage(_transcribedText);
      }
    }
  }

  // Updated function to send message to the therapy chatbot API
  // Fixed sendMessage function to properly handle content type headers
  Future<void> sendMessage(String message) async {
    setState(() {
      isTyping = true;
    });

    // Add user message to chat
    addChatMessage(message, true);

    // Clear text field after sending
    _messageController.clear();

    try {
      // Create the request body as a JSON string first
      final String jsonBody = json.encode({
        "message": message,
        "user_id": "user123", // Replace with actual user ID if available
        "session_id": sessionId,
        "is_final": false
      });

      // Make the HTTP POST request
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonBody,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final botResponse = data['response'];

        // Add bot response to chat
        addChatMessage(botResponse, false);

        // Read response aloud if enabled
        if (shouldReadAloud) {
          await flutterTts.speak(botResponse);
        }
      } else {
        print('Failed to get response: ${response.statusCode}');
        print('Response body: ${response.body}');
        addChatMessage("Sorry, I'm having trouble connecting right now. Please try again later.", false);
      }
    } catch (e) {
      print('Error connecting to API: $e');
      addChatMessage("Network error. Please check your connection and try again.", false);
    } finally {
      setState(() {
        isTyping = false;
      });
    }
  }
  // For ending the conversation
  Future<void> endConversation() async {
    try {
      // Final message to mark end of session
      final Map<String, dynamic> requestBody = {
        "message": "End session",
        "user_id": "user123", // Replace with actual user ID
        "session_id": sessionId,
        "is_final": true
      };
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(requestBody),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data.containsKey('summary')) {
          print('Session summary: ${data['summary']}');
          // You could display this summary to the user if desired
        }
      }
    } catch (e) {
      print('Error ending conversation: $e');
    }
  }

  // Helper function for min (to avoid errors with string truncation)
  int min(int a, int b) {
    return a < b ? a : b;
  }

  // Send message and clear text field
  void handleSendMessage() {
    final message = _messageController.text.trim();
    if (message.isNotEmpty) {
      _messageController.clear();
      sendMessage(message);
    }
  }

  LinearGradient get gradient => LinearGradient(
    colors: [green, blue],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  BoxDecoration get gradientButton => BoxDecoration(
    gradient: gradient,
    borderRadius: BorderRadius.circular(30),
  );

  void _showApiUrlDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Update API URL"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Enter your ngrok URL (without '/chat'):",
                  style: TextStyle(fontSize: 14)),
              TextField(
                controller: _apiUrlController,
                decoration: InputDecoration(
                  hintText: "https://f521-35-229-120-236.ngrok-free.app",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                _updateApiUrl();
                Navigator.pop(context);
              },
              child: Text("Update"),
            ),
          ],
        );
      },
    );
  }

  // New method for 3D-like effect using Transform
  Widget _buildAvatar() {
    if (is3DMode) {
      // Use Transform for a pseudo-3D effect
      return Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001) // perspective
          ..rotateY(0.1 * _animation.value)
          ..scale(_animation.value),
        child: _getAvatarImage(),
      );
    } else {
      return _getAvatarImage();
    }
  }

  // Helper method to get the appropriate avatar image
  Widget _getAvatarImage() {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4F8),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
        image: (selectedAvatar == 'male' || selectedAvatar == 'female')
            ? DecorationImage(
          image: AssetImage(
            selectedAvatar == 'male'
                ? 'assets/images/male_avatar.jpg'
                : 'assets/images/female_avatar.jpg',
          ),
          fit: BoxFit.contain,
        )
            : null,
      ),
      child: (selectedAvatar != 'male' && selectedAvatar != 'female')
          ? Icon(Icons.person, size: 80, color: blue)
          : null,
    );
  }

  // Typing indicator animation
  Widget _buildTypingIndicator() {
    return Row(
      children: List.generate(
        3,
            (index) => Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: green,
            shape: BoxShape.circle,
          ),
          child: TweenAnimationBuilder(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 600 + (index * 200)),
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(0, -3 * (value as double)),
                child: child,
              );
            },
            child: Container(),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/pattern.jpg'),
            fit: BoxFit.cover,
            repeat: ImageRepeat.repeat,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.7),
              BlendMode.modulate,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: green),
                      onPressed: () {
                        // End conversation before navigating away
                        endConversation().then((_) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => HomeScreen()),
                                (Route<dynamic> route) => false, // removes all previous routes
                          );
                        });
                      },
                    ),

                    const SizedBox(width: 100),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const SizedBox(height: 15),
                        Container(
                          decoration: gradientButton,
                          child: ElevatedButton(
                            onPressed: _showAvatarSelectionDialog,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Choose Avatar",
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const Text("3D Mode", style: TextStyle(fontFamily: 'Sora', fontSize: 12, fontWeight: FontWeight.bold)),
                            Switch(
                              value: is3DMode,
                              onChanged: (value) => setState(() => is3DMode = value),
                              activeColor: green,
                              activeTrackColor: blue.withOpacity(0.6),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Animated Avatar Circle
                Center(child: _buildAvatar()),

                const SizedBox(height: 5),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    "Your virtual companion is ready to chat!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Sora',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B5E3A),
                    ),
                  ),
                ),

                // Chat List
                SizedBox(
                  height: 200, // Made taller for better visibility
                  child: ListView.builder(
                    itemCount: chatMessages.length + (isTyping ? 1 : 0),
                    reverse: true,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemBuilder: (context, index) {
                      // Show typing indicator
                      if (isTyping && index == 0) {
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F4F8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Text(isConnecting ? "Connecting to server..." : "Bot is typing",
                                  style: TextStyle(color: green, fontWeight: FontWeight.bold)),
                              const SizedBox(width: 8),
                              _buildTypingIndicator(),
                            ],
                          ),
                        );
                      }

                      // Adjust index if typing indicator is showing
                      final messageIndex = isTyping ? index - 1 : index;
                      if (messageIndex < 0) return null;

                      final message = chatMessages[messageIndex];
                      final isUserMessage = message.startsWith("You:");

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isUserMessage ? const Color(0xFFE3F2FD) : const Color(0xFFF0F4F8),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isUserMessage ? blue.withOpacity(0.3) : green.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          message,
                          style: TextStyle(
                            color: isUserMessage ? blue : green,
                            fontWeight: isUserMessage ? FontWeight.normal : FontWeight.bold,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 5),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left side buttons
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 140,
                          height: 40,
                          decoration: gradientButton,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "View Doctors",
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 120,
                          height: 40,
                          decoration: gradientButton,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "View Plan",
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Update API button on right side
                    Container(
                      width: 110,
                      height: 40,
                      decoration: gradientButton,
                      child: ElevatedButton(
                        onPressed: _showApiUrlDialog,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          "Update API",
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // API Status info
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Text(
                    "Server URL: $apiUrl | Session ID: $sessionId",
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ),

                // Chat Input
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        cursorColor: green,
                        decoration: InputDecoration(
                          hintText: _isListening
                              ? "Listening..."
                              : "How you feeling?...",
                          filled: true,
                          fillColor: const Color(0xFFF0F4F8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: green, width: 3),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: handleSendMessage,
                      color: blue,
                    ),
                    IconButton(
                      icon: Icon(_isListening ? Icons.mic_off : Icons.mic),
                      onPressed: _listen,
                      color: _isListening ? Colors.red : blue,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAvatarSelectionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Select Avatar"),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      selectAvatar('male');
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      'assets/images/male_avatar.jpg',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  const Text("Male"),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      selectAvatar('female');
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      'assets/images/female_avatar.jpg',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  const Text("Female"),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}





