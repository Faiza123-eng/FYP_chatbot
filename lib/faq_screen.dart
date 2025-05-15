import 'package:flutter/material.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  final List<Map<String, String>> faqs = const [
    {
      'question': 'What is HeardHeard?',
      'answer': 'HeardHeard is a mental health app that helps you track your mood, talk to a chatbot, and connect with professionals.'
    },
    {
      'question': 'Is my data private?',
      'answer': 'Yes, all your personal and mood data are stored securely and are not shared without your permission.'
    },
    {
      'question': 'How can I contact support?',
      'answer': 'You can contact our support team by navigating to the "Contact Us" section in your profile.'
    },
    {
      'question': 'Can I access reports for free?',
      'answer': 'You can view limited reports for free. Full access requires a premium subscription.'
    },
    {
      'question': 'Can I edit my personal details?',
      'answer': 'Yes, go to your profile > personal info to edit your name and email.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xFF4CAF50);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQs'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: faqs.length,
          separatorBuilder: (_, __) => const Divider(height: 24),
      itemBuilder: (context, index) {
        final faq = faqs[index];
        return ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 12),
          collapsedIconColor: greenColor,
          iconColor: greenColor,
          title: Text(faq['question']!,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(faq['answer']!),
            )
          ],
        );
      },
    ),
    );
  }
}
