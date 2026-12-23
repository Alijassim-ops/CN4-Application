import 'package:flutter/material.dart';
import '../models/app_subject.dart';
import 'login_page.dart';
import 'posts_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CN4 Subjects'),
        actions: [
          IconButton(
            tooltip: 'Representative Login',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginPage(),
              ),
            ),
            icon: const Icon(Icons.admin_panel_settings_outlined),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: appSubjects.length,
        itemBuilder: (context, index) {
          final subject = appSubjects[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              leading: Icon(
                subject.icon,
                color: const Color(0xFF71877B),
                size: 30,
              ),
              title: Text(
                subject.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PostsPage(subject: subject),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}