import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation',
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(),
        '/second': (context) => const ResultPage(),
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, String>?;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Nome: ${args!['name']}'),
            Text('Email: ${args['email']}'),
          ],
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameInput = TextEditingController();
  final TextEditingController emailInput = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Página Inicial"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        decoration: BoxDecoration(color: Color.fromRGBO(51, 51, 51, 1)),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                key: _formKey,
                child: Card(
                  color: Color.fromRGBO(246, 246, 246, 1),
                  margin: EdgeInsets.all(20),
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      children: [
                        Text("Crie sua conta", style: TextStyle(fontSize: 20)),

                        SizedBox(height: 40),

                        TextFormField(
                          controller: nameInput,
                          keyboardType: TextInputType.name,
                          validator: (value) {
                            if (value!.length < 5) {
                              return "A senha deve conter mais de 5 caracteres!";
                            }
                          },
                          decoration: CustomInputDecoration.build(
                            "Insira seu nome",
                            Icons.person,
                          ),
                        ),

                        SizedBox(height: 24),

                        TextFormField(
                          controller: emailInput,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Obrigatório informar um email";
                            }

                            final regex = RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                            );

                            if (regex.hasMatch(value) == false) {
                              return "Obrigatório informar um email válido";
                            }

                            return null;
                          },
                          decoration: CustomInputDecoration.build(
                            "Insira seu e-mail",
                            Icons.mail,
                          ),
                        ),

                        SizedBox(height: 24),

                        ElevatedButton(
                          style: TextButton.styleFrom(
                            foregroundColor: const Color.fromARGB(
                              255,
                              255,
                              255,
                              255,
                            ),
                            backgroundColor: Colors.blueAccent,
                          ),
                          onPressed: () {
                            final isValid = _formKey.currentState!.validate();
                            if (isValid) {
                              Navigator.pushNamed(
                                context,
                                '/second',
                                arguments: {
                                  'name': nameInput.text,
                                  'email': emailInput.text,
                                },
                              );
                              nameInput.clear();
                              emailInput.clear();
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              "Criar conta",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomInputDecoration {
  static InputDecoration build(String hintText, IconData icon) {
    return InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: BorderSide(
          color: const Color.fromARGB(255, 255, 236, 68),
          width: 3,
        ),
      ),
    );
  }
}
