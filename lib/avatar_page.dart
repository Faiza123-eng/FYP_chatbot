import 'package:flutter/material.dart';
import 'package:heartheard/HomeScreen.dart';
// import 'package:flutter_unity_widget/flutter_unity_widget.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;



class AvatarPage extends StatefulWidget {
  const AvatarPage({super.key});

  @override
  AvatarPageState createState() => AvatarPageState();
}

class AvatarPageState extends State<AvatarPage> {
  static const String API_KEY = 'AIzaSyAvoJ7vK5LgtsyxekAAiHDqDVSZZaVn1dE';
// AIzaSyDFwzr66r0zpoWw31aPTZoQjcsYMhRncUo
  //AIzaSyCmK9rG9HjQC4IXia7WDysmSwjCv3b4GuI
  // AIzaSyAvoJ7vK5LgtsyxekAAiHDqDVSZZaVn1dE
  bool is3DMode = false;
  String selectedAvatar = 'default';
  List<String> chatMessages = [];

  final TextEditingController _messageController = TextEditingController();
  bool isSending = false;


  final Color green = const Color(0xFF1B5E3A);
  final Color blue = const Color(0xFF4A90E2);

  // late UnityWidgetController _unityWidgetController;
  //
  // void onUnityCreated(UnityWidgetController controller) {
  //   _unityWidgetController = controller;
  // }


  void selectAvatar(String avatar) {
    setState(() {
      selectedAvatar = avatar;
    });
  }

  void addChatMessage(String message) {
    setState(() {
      chatMessages.insert(0, message); // latest on top
    });
  }

  Future<void> sendMessage() async {
    final userMessage = _messageController.text.trim();
    if (userMessage.isEmpty) return;

    addChatMessage("You: $userMessage");
    _messageController.clear();

    setState(() {
      isSending = true;
    });

    try {
      final response = await http.post(

        // Uri.parse("https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$API_KEY"),
        Uri.parse("https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash-8b:generateContent?key=$API_KEY"),

        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": userMessage}
              ]
            }
          ]
        }),
      );


      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      final data = jsonDecode(response.body);
      final botText = data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"];

      // if (botText != null) {
      //   addChatMessage("Bot: $botText");
      // }
      if (botText != null) {
        final cleanedText = botText.replaceAll(RegExp(r'\*+'), '').trim();
        addChatMessage("Bot: $cleanedText");
      }

      else {
        addChatMessage("Bot: [No response]");
      }
    } catch (e) {
      addChatMessage("Bot: [Error fetching response]");
    } finally {
      setState(() {
        isSending = false;
      });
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
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                              (Route<dynamic> route) => false, // removes all previous routes
                        );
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

                // Avatar Circle
                // Container(
                //   width: 200,
                //   height: 200,
                //   decoration: BoxDecoration(
                //     color: const Color(0xFFF0F4F8),
                //     shape: BoxShape.circle,
                //     boxShadow: [
                //       BoxShadow(
                //         color: Colors.black12.withOpacity(0.2),
                //         blurRadius: 10,
                //         spreadRadius: 2,
                //       ),
                //     ],
                //     image: !is3DMode && (selectedAvatar == 'male' || selectedAvatar == 'female')
                //         ? DecorationImage(
                //       image: AssetImage(
                //         selectedAvatar == 'male'
                //             ? 'assets/images/male_avatar.jpg'
                //             : 'assets/images/female_avatar.jpg',
                //       ),
                //       fit: BoxFit.contain,
                //     )
                //         : null,
                //   ),
                //   child: is3DMode
                //       ? Icon(Icons.threed_rotation, size: 80, color: green)
                //       : (selectedAvatar != 'male' && selectedAvatar != 'female')
                //       ? Icon(Icons.person, size: 80, color: blue)
                //       : null,
                // ),
                SizedBox(
                  width: 200,
                  height: 200,
                  child: is3DMode
                  //     ? UnityWidget(
                  //   onUnityCreated: onUnityCreated,
                  // )
                  //     ? Icon(Icons.threed_rotation, size: 80, color: green) // 3D placeholder
                      ? Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage('assets/images/avatarnew.png'), // or use NetworkImage if online
                        fit: BoxFit.contain,

                      ),
                    ),
                  )
                      : Container(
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
                  ),
                ),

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
                  height: 250,
                  child: ListView.builder(
                    itemCount: chatMessages.length,
                    reverse: true,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F4F8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(chatMessages[index]),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 5),

                // Buttons
                // Align(
                //   alignment: Alignment.topLeft,
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Container(
                //         width: 140,
                //         height: 50,
                //         decoration: gradientButton,
                //         child: ElevatedButton(
                //           onPressed: () {},
                //           style: ElevatedButton.styleFrom(
                //             backgroundColor: Colors.transparent,
                //             shadowColor: Colors.transparent,
                //             shape: RoundedRectangleBorder(
                //               borderRadius: BorderRadius.circular(30),
                //             ),
                //           ),
                //           child: const Text(
                //             "View Doctors",
                //             style: TextStyle(
                //               fontFamily: 'Sora',
                //               color: Colors.white,
                //               fontWeight: FontWeight.bold,
                //             ),
                //           ),
                //         ),
                //       ),
                //       const SizedBox(height: 8),
                //       Container(
                //         width: 120,
                //         height: 50,
                //         decoration: gradientButton,
                //         child: ElevatedButton(
                //           onPressed: () {},
                //           style: ElevatedButton.styleFrom(
                //             backgroundColor: Colors.transparent,
                //             shadowColor: Colors.transparent,
                //             shape: RoundedRectangleBorder(
                //               borderRadius: BorderRadius.circular(30),
                //             ),
                //           ),
                //           child: const Text(
                //             "View Plan",
                //             style: TextStyle(
                //               fontFamily: 'Sora',
                //               color: Colors.white,
                //               fontWeight: FontWeight.bold,
                //             ),
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),

                const SizedBox(height: 8),

                // Chat Input
                // Row(
                //   children: [
                //     Expanded(
                //       child: TextField(
                //         cursorColor: green,
                //         onSubmitted: addChatMessage,
                //         decoration: InputDecoration(
                //           hintText: "How you feeling?...",
                //           filled: true,
                //           fillColor: const Color(0xFFF0F4F8),
                //           border: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(30),
                //             borderSide: BorderSide(color: green, width: 3),
                //           ),
                //         ),
                //       ),
                //     ),
                //     const SizedBox(width: 8),
                //     IconButton(
                //       icon: const Icon(Icons.mic),
                //       onPressed: () {},
                //       color: blue,
                //     ),
                //   ],
                // ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        cursorColor: green,
                        onSubmitted: (val) => sendMessage(),
                        decoration: InputDecoration(
                          hintText: "How you feeling?...",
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
                      icon: isSending
                          ? const CircularProgressIndicator()
                          : const Icon(Icons.send),
                      onPressed: isSending ? null : sendMessage,
                      color: blue,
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