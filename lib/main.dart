import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/cubit/notes_cubit/notes_cubit_cubit.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/provider/changemode.dart';
import 'package:note_app/screens/splash_screen.dart';
import 'package:note_app/widgets/my_bloc_observer.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(noteBoxKey);
  Bloc.observer = MyBlocObserver();
  runApp(
    ChangeNotifierProvider(create: (context) => Changemode(), child: NoteApp()),
  );
}

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = Provider.of<Changemode>(context);
    return BlocProvider<NotesCubitCubit>(
      create: (context) => NotesCubitCubit(),
      child: MaterialApp(
        themeAnimationCurve: Curves.fastOutSlowIn,
        themeAnimationDuration: Duration(milliseconds: 1500),
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: mode.isDark ? ThemeMode.dark : ThemeMode.light,
        home: SplashScreen(),
      ),
    );
  }
}
