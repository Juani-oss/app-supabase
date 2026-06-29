import 'package:app_12/main.dart';
import 'package:flutter/material.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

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
  TextEditingController nick = TextEditingController();
  return (
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        TextField(
          controller: correo,
          decoration: InputDecoration(labelText: "CORREO"),
        ),
        TextField(
          controller: contrasena,
          obscureText: true,
          decoration: InputDecoration(labelText: "CONTRASEÑA"),
        ),
        TextField(
          controller: nick,
          decoration: InputDecoration(labelText: "NICK"),
        ),
        ElevatedButton.icon(
        onPressed: ()=>registro(context, correo, contrasena),
        label: Text("Registro"),
        icon: Icon(Icons.app_registration),
        ),

      ],) // Column
  );
}

Future<void> registro(context, correo, contrasena) async {
  try {
    await supabase.auth.signUp(
      email: correo.text,
      password: contrasena.text,
    );

    Navigator.pushNamed(context, "/guardar");
  } catch (e) {
    showDialog(context: context, builder:(context) =>
      AlertDialog(
        title: Text("Error"),
        content: Text(e.toString()),
      )
    );
  }
}
