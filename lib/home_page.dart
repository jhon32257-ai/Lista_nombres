import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const List<String> nombres = ["Edward", "Alex", "Joanna", "Yissel"];

  void mostrarMensaje(BuildContext context, String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(title: Text(mensaje));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de nombres", style: TextStyle(fontSize: 34)),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: nombres.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(nombres[index]),
            subtitle: Text("Elemento"),
            leading: Icon(Icons.add),
            trailing: Icon(Icons.delete),
            onTap: () {
              mostrarMensaje(context, "Haz elegido a ${nombres[index]}");
            },
          );
        },
      ),
    );
  }
}
