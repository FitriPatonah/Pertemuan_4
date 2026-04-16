import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/chip_widget.dart';
import 'package:flutter_application_1/widgets/header_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'nama kamu',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Adventure Guild",
            style: TextStyle(fontWeight: .bold, color: Colors.blue),
          ),
          backgroundColor: Colors.pinkAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              HeaderWidget(name: "fitri", level: 4, role: "semua",),
              SizedBox(height: 8,),
              Row(
                children: [
                  ChipWidget(
                    color: Colors.tealAccent, 
                    icon: Icons.favorite, 
                    value: 18, 
                    label: "label",
                    ),
                  ChipWidget(
                    color: Colors.redAccent, 
                    icon: Icons.water_drop,
                    value: 18, 
                    label: "label",
                    ),
                  ChipWidget(
                    color: Colors.limeAccent, 
                    icon: Icons.shield, 
                    value: 18, 
                    label: "label",
                    ),
                ],
              ),
              Text("Quest List")
            ],
          ),
        ),
      ),
    );
  }
}