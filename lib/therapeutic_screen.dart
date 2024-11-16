import 'package:flutter/material.dart';

class TherapeuticScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Therapeutic',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 4, 50, 119), // Dark blue color
            fontSize: 30,
          ),
        ),
      ),
      body: SingleChildScrollView(
        // Make the whole screen scrollable
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Your personalized path to relaxation',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  TextSpan(
                    text: '\nand healing starts here.',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 170, // Adjusted height for smaller image
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/therapeutic.jpg'),
                  // fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // Ensures space between text and button
              children: [
                Text(
                  'Popular',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 4, 50, 119),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // Add your onPressed action here
                  },
                  child: Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 4, 50, 119),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Container(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CardItem(
                    title: 'Anxiety',
                    description: 'Turn down the stress volume',
                    imageUrl: 'assets/yogaa.png',
                    backgroundColor: Color.fromARGB(255, 108, 196, 255),
                  ),
                  CardItem(
                      title: 'Stress Relief',
                      description: 'Find your calm',
                      imageUrl: 'assets/yogaa.png',
                      backgroundColor: Color(0xFF72A0C1)),
                  CardItem(
                      title: 'Meditation',
                      description: 'Breathe in peace',
                      imageUrl: 'assets/yogaa.png',
                      backgroundColor: Color(0xFFFFC0CB)),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text(
              'New',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 4, 50, 119),
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CardItem(
                      title: 'Happiness',
                      description: 'Daily Calm',
                      imageUrl: 'assets/yogaa.png',
                      backgroundColor: Color(0xFFC0EAFF)),
                  CardItem(
                    title: 'Mindfulness',
                    description: 'Be present',
                    imageUrl: 'assets/yogaa.png',
                    backgroundColor: Color(0xFFFFC0CB),
                  ),
                  CardItem(
                    title: 'Yoga',
                    description: 'Stretch and relax',
                    imageUrl: 'assets/yogaa.png',
                    backgroundColor: Color.fromARGB(255, 104, 223, 211),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CardItem extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final Color backgroundColor;

  const CardItem({
    Key? key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 120, // Set a fixed height similar to your reference
      margin: EdgeInsets.only(right: 10),
      child: Card(
        color: backgroundColor,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Text content on the left
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Wrap(
                      children: title.split(' ').map((word) {
                        return Text(
                          word,
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 5),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              // Image on the right
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  imageUrl,
                  height: 200, // Adjusted for the reference image
                  width: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
