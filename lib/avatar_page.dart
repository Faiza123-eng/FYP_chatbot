


import 'package:flutter/material.dart';


class AvatarPage extends StatefulWidget {
  const AvatarPage({super.key});

  @override
  AvatarPageState createState() => AvatarPageState();
}

class AvatarPageState extends State<AvatarPage> {
  bool is3DMode = false;
  String selectedAvatar = 'default'; // Placeholder for selected avatar type
  List<String> chatMessages = []; // Stores chat messages

  void selectAvatar(String avatar) {
    setState(() {
      selectedAvatar = avatar;
    });
  }

  void addChatMessage(String message) {
    setState(() {
      chatMessages.add(message);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Container(
        width: double.infinity,
        height: double.infinity,
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage('assets/images/pattern.jpg'), // Replace with your image file
        //     fit: BoxFit.none,
        //     repeat: ImageRepeat.repeat,// Makes the image cover the entire screen
        //     colorFilter: ColorFilter.mode(
        //
        //       Colors.transparent, // Lighten the image
        //       BlendMode.dst,
        //     ),
        //   ),
        // ),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/pattern.jpg'),
            fit: BoxFit.cover,
            repeat: ImageRepeat.repeat,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.7), // Adjust opacity as needed
              BlendMode.modulate,
            ),
          ),
        ),


        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Custom back button and page title

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF6B6EAB)),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 100),
                  // const Expanded(
                  //   child: Text(
                  //     "Your virtual companion is ready to chat!",
                  //     textAlign: TextAlign.center,
                  //     style: TextStyle(
                  //       fontFamily: 'Sora',
                  //       fontSize: 20,
                  //       fontWeight: FontWeight.w600,
                  //       color: Color(0xFF1E3A5F),
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(width: 8), // Spacing for alignment
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () {
                          _showAvatarSelectionDialog();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6B6EAB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        child: const Text(
                          "Choose Avatar",
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFFF0F4F8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 0), // Add spacing between buttons
                      Row(
                        children: [
                          const Text("3D Mode", style: TextStyle(fontFamily: 'Sora',fontSize: 12, fontWeight: FontWeight.bold)),
                          Switch(
                            value: is3DMode,
                            onChanged: (value) {
                              setState(() {
                                is3DMode = value;
                              });
                            },
                            activeColor: const Color(0xFF6B6EAB),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Center avatar display
              Container(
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
                  image: !is3DMode && (selectedAvatar == 'male' || selectedAvatar == 'female')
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
                child: is3DMode
                    ? const Icon(
                  Icons.threed_rotation,
                  size: 80,
                  color: Color(0xFF6B6EAB),
                )
                    : (selectedAvatar != 'male' && selectedAvatar != 'female')
                    ? const Icon(
                  Icons.person,
                  size: 80,
                  color: Color(0xFF6B6EAB),
                )
                    : null,
              ),

              const SizedBox(height: 5),

              const Expanded(
                child: Text(
                  "Your virtual companion is ready to chat!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Sora',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6B6EAB),
                  ),
                ),
              ),

              // Chat display (scrollable)
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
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
              ),

              const SizedBox(height: 5),

              // Add this above the chat input section
              Align(
                alignment: Alignment.topLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Placeholder for View Doctors functionality
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6B6EAB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                        child: const Text(
                          "View Doctors",
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFFF0F4F8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8), // Add vertical spacing between the buttons
                    SizedBox(
                      width: 120,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Placeholder for View Plan functionality
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6B6EAB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                        child: const Text(
                          "View Plan",
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFFF0F4F8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Chat input with audio option
              Row(
                children: [
                  Expanded(
                    child: TextField(

                      cursorColor: const Color(0xFF6B6EAB),
                      onSubmitted: addChatMessage,
                      decoration: InputDecoration(
                        hintText: "How you feeling?...",
                        filled: true,
                        fillColor: const Color(0xFFF0F4F8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(color: Color(0xFF6B6EAB), width: 3),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.mic),
                    onPressed: () {
                      // Placeholder for audio-to-text functionality
                    },
                    color: const Color(0xFF6B6EAB),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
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














