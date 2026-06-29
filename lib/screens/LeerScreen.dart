import 'package:app_12/main.dart';
import 'package:flutter/material.dart';

class Leerscreen extends StatelessWidget {
  const Leerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: lista(),
    );
  }
}

Future<List<dynamic>> leerSupabase() async {
  final data = await supabase.from('autos').select();
  return data;
}

Widget lista(){
  return FutureBuilder(future: leerSupabase(), builder: (context, snapshot) {
    if( snapshot.hasData){
      final data = snapshot.data!;

      return ListView.builder( itemCount: data.length, itemBuilder: (context, index) {
        final auto = data[index];

        return ListTile(
          title: Text(auto['placa']),
          trailing: IconButton(onPressed: ()=>eliminar(auto['placa']), icon: Icon(Icons.delete)),
        ); // ListTile

      },); // ListView.builder

    }else{
      return Text("NO hay data");
    }

  }, ); // FutureBuilder
}

Future<void> eliminar(String placa) async {
  await supabase.from('autos').delete().eq('placa', placa);
}
