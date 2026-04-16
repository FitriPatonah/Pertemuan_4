import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text("login"),

              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(label: Text("Nama")),
              ),
              TextFormField(
                controller: _levelController,
                decoration: InputDecoration(label: Text("Level")),
              ),
              SizedBox(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(_namaController.text)),
                    );
                  },
                  child: Text("login"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
