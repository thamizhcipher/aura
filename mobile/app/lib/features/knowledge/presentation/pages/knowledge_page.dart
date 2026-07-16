import 'package:flutter/material.dart';

import '../../data/repositories/local_knowledge_repository.dart';

class KnowledgePage extends StatelessWidget {
  const KnowledgePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Knowledge"),
      ),

      body: const Center(
        child: Text(
          "No knowledge imported yet.",
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          try {
            final repository = LocalKnowledgeRepository();
            final file = await repository.pickPdf();

            if (!context.mounted) return;

            if (file != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "${file.path.split('/').last} imported successfully!",
                  ),
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("No file selected"),
                ),
              );
            }
          } catch (e) {
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Theme.of(context).colorScheme.error,
                content: Text("Error: $e"),
              ),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}