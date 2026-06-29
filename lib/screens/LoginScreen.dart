import 'package:app_12/main.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SizedBox(
        width: 300,
        child: formulario(context)),), // SizedBox // Center
    ); // Scaffold
  }
}

Widget formulario(context){
  TextEditingController correo = TextEditingController();
  TextEditingController contrasena = TextEditingController();

  return (
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        TextField(
          controller: correo,
        ),
        TextField(
          controller: contrasena,
          obscureText: true,
        ),

        ElevatedButton.icon(
        onPressed: ()=>login(context, correo, contrasena),
        label: Text("Login"),
        icon: Icon(Icons.login),
        ),

      ],) // Column
  );
}

Future<void> login(context, correo, contrasena) async {
  try {
    await supabase.auth.signInWithPassword(
      email: correo.text,
      password: contrasena.text,
    );

    Navigator.pushNamed(context, "/guardar");
  } catch (e) {
    print(e);
  }
}
