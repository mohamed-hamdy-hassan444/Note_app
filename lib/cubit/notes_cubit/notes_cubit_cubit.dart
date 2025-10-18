import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/models/note_model.dart';

part 'notes_cubit_state.dart';

class NotesCubitCubit extends Cubit<NotesCubitState> {
  NotesCubitCubit() : super(NotesCubitInitial());
  List<NoteModel>? notes;

  getAllNotes() async {
    var notesBox = Hive.box<NoteModel>(noteBoxKey);
    notes = notesBox.values.toList();
    emit(NotesCubitSuccess());
  }
}
