import 'package:flutter/material.dart';
import 'package:notes_todo/add_edit/page/add_edit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 25),
          child: Text("All Notes", style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold
          ),),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 45),
            child: Icon(Icons.search, size: 32, fontWeight: FontWeight.bold,),
          ),
        ],
      ),
      body: ListView(
        children: [
          
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> AddEditPage()));
        }, 
        tooltip: 'Add Notes',
        child: Icon(Icons.add),
      ),
    );
  }
}