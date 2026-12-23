import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/app_subject.dart';
import '../models/post.dart';
import '../services/post_service.dart';
import 'add_post_page.dart';

class PostsPage extends StatelessWidget {
  final AppSubject subject;
  final bool isAdmin;

  const PostsPage({
    super.key,
    required this.subject,
    this.isAdmin = false,
  });

  @override
  Widget build(BuildContext context) {
    final service = PostService();

    return Scaffold(
      appBar: AppBar(
        title: Text(subject.name),
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton(
        backgroundColor: const Color(0xFF71877B),
        foregroundColor: Colors.white,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddPostPage(subject: subject),
          ),
        ),
        child: const Icon(Icons.add),
      )
          : null,
      body: StreamBuilder<List<Post>>(
        stream: service.postsFor(subject.id),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Could not load posts. Check Firebase setup.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final posts = snapshot.data!;

          if (posts.isEmpty) {
            return const Center(
              child: Text('No lectures or announcements yet.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      if (post.description.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(post.description),
                      ],

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          const Icon(
                            Icons.picture_as_pdf_outlined,
                            color: Color(0xFF71877B),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Lecture material',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          TextButton(
                            onPressed: () async {
                              if (post.driveLink.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'No lecture link available.',
                                    ),
                                  ),
                                );
                                return;
                              }

                              final uri = Uri.tryParse(post.driveLink);

                              if (uri != null) {
                                await launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );
                              }
                            },
                            child: const Text('Download'),
                          ),
                        ],
                      ),

                      if (isAdmin)
                        Align(
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  showEditDialog(context, post, service);
                                },
                                icon: const Icon(Icons.edit_outlined),
                              ),
                              IconButton(
                                onPressed: () async {
                                  try {
                                    await service.deletePost(post);
                                  } catch (e) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(e.toString()),
                                        ),
                                      );
                                    }
                                  }
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void showEditDialog(
      BuildContext context,
      Post post,
      PostService service,
      ) {
    final title = TextEditingController(text: post.title);
    final description = TextEditingController(text: post.description);
    final driveLink = TextEditingController(text: post.driveLink);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Post'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: title,
                decoration: const InputDecoration(
                  labelText: 'Title',
                ),
              ),
              TextField(
                controller: description,
                decoration: const InputDecoration(
                  labelText: 'Description',
                ),
              ),
              TextField(
                controller: driveLink,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'Google Drive Link',
                  hintText: 'Paste Google Drive link here',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await service.updatePost(
                  postId: post.id,
                  title: title.text,
                  description: description.text,
                  driveLink: driveLink.text,
                );

                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
              } catch (e) {
                if (dialogContext.mounted) {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: Text(e.toString()),
                    ),
                  );
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}