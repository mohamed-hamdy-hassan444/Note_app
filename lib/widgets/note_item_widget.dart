import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubit/notes_cubit/notes_cubit_cubit.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/screens/edit_note_screen.dart';

class NoteItemWidget extends StatelessWidget {
  final NoteModel model;
  const NoteItemWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => EditNoteScreen(note: model)),
        );
      },
      child: Card(
        margin: EdgeInsets.all(10),
        color: Colors.deepOrange,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ListTile(
                title: Text(
                  model.title,

                  style: TextStyle(fontSize: 30, color: Colors.black),
                ),
                subtitle: Text(
                  model.subTitle,
                 
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
                trailing: IconButton(
                  onPressed: () {
                    model.delete();
                    BlocProvider.of<NotesCubitCubit>(context).getAllNotes();
                    // context.read<NotesCubitCubit>().getAllNotes();
                  },
                  icon: Icon(Icons.delete, size: 35, color: Colors.black),
                ),
              ),
              Text(
                model.data,
                style: TextStyle(fontSize: 17, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
