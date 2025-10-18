import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubit/notes_cubit/notes_cubit_cubit.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/widgets/note_item_widget.dart';

class NoteListViewWidget extends StatefulWidget {
  const NoteListViewWidget({super.key});

  @override
  State<NoteListViewWidget> createState() => _NoteListViewWidgetState();
}

class _NoteListViewWidgetState extends State<NoteListViewWidget> {
  @override
  void initState() {
   // context.read<NotesCubitCubit>().getAllNotes();
   BlocProvider.of<NotesCubitCubit>(context).getAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubitCubit, NotesCubitState>(
      builder: (context, state) {
        List<NoteModel> notes = BlocProvider.of<NotesCubitCubit>(context).notes ?? [];
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: ListView.builder(
            itemCount: notes.length,
            itemBuilder: (_, i) {
              return NoteItemWidget(model: notes[i]);
            },
          ),
        );
      },
    );
  }
}
