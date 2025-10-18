import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:note_app/cubit/add_note_cubit/add_note_cubit.dart';
import 'package:note_app/cubit/notes_cubit/notes_cubit_cubit.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/widgets/custom_botton_widget.dart';
import 'package:note_app/widgets/custom_text_field.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ButtomSheetWidget extends StatelessWidget {
  const ButtomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AddNoteCubit>(
      create: (context) => AddNoteCubit(),
      child: BlocConsumer<AddNoteCubit, AddNoteState>(
        listener: (context, state) {
          if (state is AddNoteFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('error!!')));
          }
          if (state is AddNoteSucces) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return ModalProgressHUD(
            inAsyncCall: state is AddNoteLoading,
            child: AddNoteForm(),
          );
        },
      ),
    );
  }
}

class AddNoteForm extends StatefulWidget {
const  AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  final GlobalKey<FormState> formKey = GlobalKey();

  String? title, subTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 10.0,
        right: 10,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 20),
              CustomTextField(hint: 'title', onSaved: (value) => title = value),
              SizedBox(height: 20),
              CustomTextField(
                hint: 'Enter your text',
                onSaved: (value) => subTitle = value,
                maxLines: 6,
              ),
              SizedBox(height: 20),
              CustomBottonWidget(
                onClick: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    var dateNow = DateTime.now();
                    var formattedDate = DateFormat(
                      'dd-MM-yyyy',
                    ).format(dateNow);
                    NoteModel noteModel = NoteModel(
                      title: title!,
                      subTitle: subTitle!,
                      data: formattedDate,
                      color: Colors.blueAccent.value,
                    );

                    //context.watch<AddNoteCubit>().addNote(noteModel);
                    BlocProvider.of<AddNoteCubit>(context).addNote(noteModel);
                    BlocProvider.of<NotesCubitCubit>(context).getAllNotes();
                    //context.watch<NotesCubitCubit>().getAllNotes();
                  }
                },
              ),

              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
