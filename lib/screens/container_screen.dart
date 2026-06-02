import 'package:flutter/material.dart';

class ContainerScreen extends StatefulWidget {
  const ContainerScreen({super.key});

  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}

class _ContainerScreenState extends State<ContainerScreen> {
  double width = 150; // variable para el ancho
  double height = 150; // variable para el alto
  double borderRadius = 20; // variable para los bordes redondeados
  Color color = Colors.amber; // variable para el color

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Container")),

      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SizedBox(
                child: Container(child: Center(child: Text("Container"))),
              ),
            ),
          ),

          Expanded(
            child: Container(
              child: Column(
                children: [
                  Text("Ancho (Width): 150 px"),
                  Slider(
                    value: 150,
                    min: 0,
                    max: 250,
                    activeColor: Colors.blue,
                    onChanged: (value) {},
                  ),

                  Text("Alto (Height): 150 px"),
                  Slider(
                    value: 150,
                    min: 0,
                    max: 250,
                    activeColor: Colors.blue,
                    onChanged: (value) {},
                  ),

                  Text("BorderRadius: 20 px"),
                  Slider(
                    value: 20,
                    min: 0,
                    max: 150,
                    activeColor: Colors.blue,
                    onChanged: (value) {},
                  ),

                  Text("Color:"),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
