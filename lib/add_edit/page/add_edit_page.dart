import 'package:flutter/material.dart';

class AddEditPage extends StatefulWidget {
  const AddEditPage({super.key});
  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final titlecontroller = TextEditingController();
  final notecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Note", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titlecontroller,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: "Enter title", 
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),
                border: InputBorder.none,
              ),
            ),
            SizedBox(height: 10,),
            Expanded(
              child: TextField(
                controller: notecontroller,  
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  hintText: "Write your notes here.....",
                  hintStyle: TextStyle(
                    color: Colors.grey
                  ),
                  border: InputBorder.none
                ),
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: (){},
        child: Text("Save"),
      ),
    );
  }
}