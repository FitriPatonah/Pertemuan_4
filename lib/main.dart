import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/login_page.dart';
import 'package:flutter_application_1/widgets/chip_widget.dart';
import 'package:flutter_application_1/widgets/header_widget.dart';
import 'package:flutter_application_1/widgets/quest_widget.dart';
import 'package:flutter_application_1/widgets/quest_model.dart';
import 'package:flutter_application_1/widgets/quest_list_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'nama kamu',
      initialRoute: "/",
      routes: {
        "/": (context) => HomePage(),
        "/login": (context) => LoginPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // ← Data quest didefinisikan di sini, di dalam build
    final List<QuestModel> questList = const [
      QuestModel(title: 'Buah',    reward: '10000'),
      QuestModel(title: 'Sayur',   reward: '5000'),
      QuestModel(title: 'Protein', reward: '8000'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Adventure Guild",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderWidget(name: "Fitri", level: 4, role: "semua", rank: "kamu"),
              SizedBox(height: 8),
              Row(
                children: [
                  ChipWidget(
                    color: Colors.deepOrangeAccent,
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
              Text("Quest List"),
              Text("Hello PR"),
              QuestListWidget(quests: questList),
            ],
          ),
        ),
      ),
    );
  }
}