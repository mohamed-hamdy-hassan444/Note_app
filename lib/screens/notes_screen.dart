import 'package:flutter/material.dart';
import 'package:note_app/provider/changemode.dart';
import 'package:note_app/widgets/buttom_sheet_widget.dart';
import 'package:note_app/widgets/note_list_view.dart';
import 'package:provider/provider.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = Provider.of<Changemode>(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.book_outlined, size: 35, color: Colors.deepOrange),
            SizedBox(width: 7),
            Text(
              "My Notes",
              style: TextStyle(
                fontSize: 35,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              mode.changeMode();
            },
            icon: Icon(
              mode.isDark ? Icons.light_mode : Icons.dark_mode,
              size: 35,
            ),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 40)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,

            builder: (context) {
              return ButtomSheetWidget();
            },
          );
        },
        backgroundColor: Colors.white38,
        child: Icon(Icons.add, color: Colors.deepOrange),
      ),
      body: NoteListViewWidget(),
    );
  }
}
