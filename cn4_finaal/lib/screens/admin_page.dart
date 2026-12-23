import 'package:flutter/material.dart';
import '../models/app_subject.dart';
import '../services/auth_service.dart';
import 'posts_page.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Representative Panel'),
        actions: [
          IconButton(
            onPressed: () async {
              await AuthService().logout();
              if (!context.mounted) return;
              Navigator.pop(context);
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: appSubjects.map((subject) => Card(
          child: ListTile(
            leading: Icon(
              subject.icon,
              color: const Color(0xFF71877B),
            ),
            title: Text(subject.name),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PostsPage(
                  subject: subject,
                  isAdmin: true,
                ),
              ),
            ),
          ),
        )).toList(),
      ),
    );
  }
}