import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/data/database/notes_database.dart';
import 'package:notes_app/presentation/screens/notes_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();
    fetchNotes;
  }

  Future<void> fetchNotes() async {
    final fetchedNotes = await NotesDatabase.instance.getNotes();

    setState(() {
      notes = fetchedNotes;
    });
  }

  final List<Color> notesColors = [
    Color(0xFFFD4A6B), // neon red
    Color(0xFFFC3131), // deep red
    Color(0xFFFDA42D), // vivid orange
    Color(0xFFFFEA00), // sharp yellow
    Color(0xFF00E676), // neon green
    Color(0xFF00C853), // strong green
    Color(0xFF00B0FF), // bright blue
    Color(0xFF2962FF), // royal blue
    Color(0xFF651FFF), // electric purple
    Color(0xFFAA00FF), // hot purple
    Color(0xFFF50057), // hot pink
    Color(0xFF1DE9B6), // sharp teal
  ];

  void showNotesDialog(
      {int? id, String? title, String? content, int colorIndex = 0}) {
    showDialog(context: context, builder: (dialogContext) {
      return NotesDialog(
        colorIndex: colorIndex,
          notesColors: notesColors,
      noteId: id,
      title: title,
      content: content,
        onNoteSaved: (newTitle, newDescription, newColorIndex, currentDate) async {
          if(id == null){
            await NotesDatabase.instance.addNotes(newTitle, newDescription, currentDate, newColorIndex);
          }else{
            await NotesDatabase.instance.updateNote(newTitle, newDescription, currentDate, newColorIndex, id);
          }
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Notes',
          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showNotesDialog();
        },
        backgroundColor: Colors.white,
        child: Icon(Icons.add, color: Colors.black),
      ),
      body: notes.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.note_outlined, size: 80, color: Colors.grey[600]),
            SizedBox(height: 20),
            Text(
              'No Notes Found',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[400],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      )
          : Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];

            return Text(note['title']);
          },
        ),
      ),
    );
  }
}
