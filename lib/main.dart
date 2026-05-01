import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  TextEditingController nomController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController telephoneController = TextEditingController();

  bool isChecked = false;
  String textAffiche = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Formulaire d\'inscription')),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(child: Center(child: Text('inscription :'))),

              TextField(
                controller: nomController,
                decoration: InputDecoration(
                  labelText: 'Nom ',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),

              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email ',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),

              TextField(
                controller: telephoneController,
                decoration: InputDecoration(
                  labelText: 'Téléphone ',
                  border: OutlineInputBorder(),
                ),
              ),

              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (bool? value) {
                      setState(() {
                        isChecked = value ?? false;
                      });
                    },
                  ),
                  Text('j\'accepte les conditions d\'utilisation'),
                ],
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (isChecked) {
                      // ← VÉRIFIEZ
                      textAffiche =
                          'Nom: ${nomController.text}\n'
                          'Email: ${emailController.text}\n'
                          'Téléphone: ${telephoneController.text}';
                    } else {
                      textAffiche = 'Cochez la case d\'abord!';
                    }
                  });
                },
                child: Text('Soumettre'),
              ),

              SizedBox(height: 20),
              Text(textAffiche, style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nomController.dispose();
    emailController.dispose();
    telephoneController.dispose();
    super.dispose();
  }
}
