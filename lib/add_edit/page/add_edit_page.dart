import 'package:flutter/material.dart';
import 'package:notes_todo/db/page/db_helper.dart';

class AddEditPage extends StatefulWidget {
  final Map<String, dynamic>? note;
  const AddEditPage({super.key, this.note});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final DbHelper dbHelper = DbHelper();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      titleController.text = widget.note!["title"];
      contentController.text = widget.note!["content"];
    }
  }

  Future<void> saveNote() async {
    String title = titleController.text.trim();
    String content = contentController.text.trim();

    if (title.isNotEmpty && content.isNotEmpty) {
      await dbHelper.insertOrUpdateNote(
        id: widget.note != null ? widget.note!['id'] : null,
        title: title,
        content: content,
      );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Both title and content are required")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.note != null ? "Edit Note" : "Add Note",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              child: TextField(
                controller: titleController,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: "Enter title",
                  hintStyle: const TextStyle(
                    color: Colors.grey,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: contentController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  hintText: "Write your notes here...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: saveNote,
        backgroundColor: Colors.green,
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }
}
