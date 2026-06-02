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
      appBar: AppBar(
        title: Text("Container"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(child: Text("Container")),
                ),
              ),
            ),
          ),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                        color: Colors.red,
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                        color: Colors.amber,
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                        color: Colors.green,
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.circle, size: 50),
                        color: Colors.blue,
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
