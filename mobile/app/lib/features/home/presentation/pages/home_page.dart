import 'package:flutter/material.dart';

import '../../../../shared/widgets/aura_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const Text(
                "Good Evening 👋",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Bharathi",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 40),

              AuraCard(
                icon: Icons.chat_rounded,
                title: "Chat",
                subtitle: "Talk naturally with AURA",
                onTap: () {},
              ),

              AuraCard(
                icon: Icons.memory_rounded,
                title: "Memory",
                subtitle: "Remember everything",
                onTap: () {},
              ),

              AuraCard(
                icon: Icons.description_rounded,
                title: "Documents",
                subtitle: "Search your files instantly",
                onTap: () {},
              ),

              AuraCard(
                icon: Icons.task_alt_rounded,
                title: "Tasks",
                subtitle: "Stay organized",
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}