import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'src/di/injection.dart';
import 'src/presentation/bloc/rotate_bloc.dart';
import 'src/presentation/pages/home_page.dart';
import 'package:get_it/get_it.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.blue,
      colorScheme: ColorScheme.dark(
        primary: Colors.blue.shade800,
        secondary: Colors.blueAccent,
      ),
      scaffoldBackgroundColor: const Color(0xFF0F1724),
      useMaterial3: true,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GetIt.I<RotateBloc>()),
      ],
      child: MaterialApp(
        title: 'Delosi - Rotar Matriz',
        theme: theme,
        home: const HomePage(),
      ),
    );
  }
}
