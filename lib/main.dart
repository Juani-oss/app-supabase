import 'package:app_12/screens/WelcomScreen.dart';
import 'package:app_12/screens/LoginScreen.dart';
import 'package:app_12/screens/RegistroScreen.dart';
import 'package:app_12/screens/LeerScreen.dart';
import 'package:app_12/screens/GuardarScreen.dart';
import 'package:app_12/screens/DetalleScreen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://ojphoyaikmajndztkamc.supabase.co',
    publishableKey: 'sb_publishable_XYodSLORfLA1iun3ydtMiQ_yfz7-Q2t',
  );

  runApp(const MainApp());
}

final supabase = Supabase.instance.client;

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      initialRoute: "/",
      routes: {
        "/": (context) => WelcomScreen(),
        "/login": (context) => Loginscreen(),
        "/registro": (context) => RegistroScreen(),
        "/leer": (context) => Leerscreen(),
        "/guardar": (context) => Guardarscreen(),
        "/detalle": (context) => DetalleScreen(),
      },
    );
  }
}
