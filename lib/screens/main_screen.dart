import 'package:flutter/material.dart';
import 'package:widgets_app/screens/container_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Inicio"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.padding, color: Colors.teal),
            title: Text("1. Container, Padding y SizedBox"),
            subtitle: Text("Cajas, Bordes y Espacios"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ContainerScreen(),
                ),
              );
            },
          ),

          Divider(),

          ListTile(
            leading: Icon(Icons.view_column, color: Colors.blueAccent),
            title: Text("2. Column y Row"),
            subtitle: Text("alineación vertical y horizontal"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {},
          ),

          Divider(),

          ListTile(
            leading: Icon(
              Icons.business_center_outlined,
              color: Colors.redAccent,
            ),
            title: Text("3. Elementos UI"),
            subtitle: Text("Text, Icon y Botones"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {},
          ),

          Divider(),
        ],
      ),
    );
  }
}
