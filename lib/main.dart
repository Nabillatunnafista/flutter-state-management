import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'repositories/login_repository.dart';
import 'repositories/portofolio_repository.dart'; // Pakai 'o'
import 'bloc/login_bloc.dart';
import 'bloc/portofolio_bloc.dart'; // Pakai 'o'
import 'screens/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => LoginRepository()),
        RepositoryProvider(create: (_) => PortofolioRepository()), // Pakai 'o'
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (ctx) => LoginBloc(ctx.read<LoginRepository>()),
          ),
          BlocProvider(
            create: (ctx) => PortofolioBloc(ctx.read<PortofolioRepository>()), // Pakai 'o'
          ),
        ],
        child: MaterialApp(
          title: 'Fista Portfolio',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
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