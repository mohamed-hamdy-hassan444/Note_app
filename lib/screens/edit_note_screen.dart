import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubit/notes_cubit/notes_cubit_cubit.dart';
import 'package:note_app/models/note_model.dart';

class EditNoteScreen extends StatefulWidget {
  final NoteModel note;

  const EditNoteScreen({super.key, required this.note});

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  // // edit
  // late TextEditingController titleController;
  // late TextEditingController subtitleController;
  String? title, subTitle;

  // //
  // @override
  // void initState() {
  //   super.initState();
  //   // تهيئة الـ controllers بالقيم الأصلية
  //   titleController = TextEditingController(text: widget.note.title);
  //   subtitleController = TextEditingController(text: widget.note.subTitle);

  //   // حفظ القيم الأولية
  //   title = widget.note.title;
  //   subTitle = widget.note.subTitle;
  // }

  // @override
  // void dispose() {
  //   // تنظيف الـ controllers عشان منحصلش memory leak
  //   titleController.dispose();
  //   subtitleController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextFormField(
          // controller:
          //     titleController, // استخدام الـ controller بدل initialValue
          onChanged: (value) => title = value,
          initialValue: widget.note.title,
          style: TextStyle(fontSize: 30),
        ),
        actions: [
          IconButton(
            onPressed: () {
              widget.note.title = title ?? widget.note.title;
              widget.note.subTitle = subTitle ?? widget.note.subTitle;
              widget.note.save();
              BlocProvider.of<NotesCubitCubit>(context).getAllNotes();
              // context.read<NotesCubitCubit>().getAllNotes();
              Navigator.pop(context);
            },
            icon: Icon(Icons.check),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(
          // controller:
          //     subtitleController, // استخدام الـ controller بدل initialValue
          onChanged: (value) => subTitle = value,

          initialValue: widget.note.subTitle,
          expands: true,
          maxLines: null,
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}
