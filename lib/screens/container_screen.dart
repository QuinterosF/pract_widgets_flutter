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
                width: width,
                height: height,
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(borderRadius),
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
                  Text("Ancho (Width): ${width.toInt()} px"),
                  Slider(
                    value: width,
                    min: 0,
                    max: 250,
                    activeColor: Colors.blue,
                    onChanged: (value) {
                      setState(() {
                        width = value;
                      });
                    },
                  ),

                  Text("Alto (Height): ${height.toInt()} px"),
                  Slider(
                    value: height,
                    min: 0,
                    max: 250,
                    activeColor: Colors.blue,
                    onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                    },
                  ),

                  Text("BorderRadius: ${borderRadius.toInt()} px"),
                  Slider(
                    value: borderRadius,
                    min: 0,
                    max: 150,
                    activeColor: Colors.blue,
                    onChanged: (value) {
                      setState(() {
                        borderRadius = value;
                      });
                    },
                  ),

                  Text("Color:"),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            color = Colors.red;
                          });
                        },
                        icon: Icon(Icons.circle, size: 50),
                        color: Colors.red,
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            color = Colors.amber;
                          });
                        },
                        icon: Icon(Icons.circle, size: 50),
                        color: Colors.amber,
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            color = Colors.green;
                          });
                        },
                        icon: Icon(Icons.circle, size: 50),
                        color: Colors.green,
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            color = Colors.blue;
                          });
                        },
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