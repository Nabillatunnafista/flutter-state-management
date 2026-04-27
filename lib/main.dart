import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'repositories/login_repository.dart';
import 'bloc/login_bloc.dart';
import 'screens/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => LoginRepository(),
      child: BlocProvider(
        create: (context) => LoginBloc(context.read<LoginRepository>()),
        child: MaterialApp(
          title: 'Fista Portfolio',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            // Menerapkan Poppins ke seluruh teks aplikasi
            textTheme: GoogleFonts.poppinsTextTheme(),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF3E2723),
              primary: const Color(0xFF3E2723),
            ),
          ),
          home: const LoginPage(),
        ),
      ),
    );
  }
}