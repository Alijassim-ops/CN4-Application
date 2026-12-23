import 'package:flutter/material.dart';
import '../models/app_subject.dart';
import '../services/post_service.dart';

class AddPostPage extends StatefulWidget {
  final AppSubject subject;

  const AddPostPage({super.key, required this.subject});

  @override
  State<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends State<AddPostPage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final driveLinkController = TextEditingController();

  bool loading = false;

  Future<void> editField({
    required String title,
    required TextEditingController controller,
    int maxLines = 1,
  }) async {
    final oldText = controller.text;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: TextField(
            controller: controller,
            maxLines: maxLines,
            autofocus: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                controller.text = oldText;
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                if (mounted) {
                  setState(() {});
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> publish() async {
    if (titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a title.'),
        ),
      );
      return;
    }

    final link = driveLinkController.text.trim();

    if (link.isNotEmpty &&
        !link.startsWith('https://drive.google.com/')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid Google Drive link.'),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await PostService().addPost(
        subjectId: widget.subject.id,
        title: titleController.text,
        description: descriptionController.text,
        driveLink: link,
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.toString().replaceFirst('Exception: ', ''),
            ),
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }

  Widget inputContainer({
    required String label,
    required String hint,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return InkWell(
      onTap: () {
        editField(
          title: label,
          controller: controller,
          maxLines: maxLines,
        );
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          controller.text.isEmpty ? hint : controller.text,
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 15,
            color: controller.text.isEmpty
                ? Colors.grey
                : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    driveLinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Lecture / Announcement'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          inputContainer(
            label: 'Title',
            hint: 'Enter lecture title',
            controller: titleController,
          ),

          const SizedBox(height: 14),

          inputContainer(
            label: 'Description',
            hint: 'Enter description',
            controller: descriptionController,
            maxLines: 3,
          ),

          const SizedBox(height: 14),

          inputContainer(
            label: 'Google Drive Link',
            hint: 'Tap to add Google Drive link',
            controller: driveLinkController,
          ),

          const SizedBox(height: 10),

          const Text(
            'Make sure file sharing is set to Anyone with the link - Viewer.',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: loading ? null : publish,
            child: loading
                ? const CircularProgressIndicator()
                : const Text('Publish'),
          ),
        ],
      ),
    );
  }
}