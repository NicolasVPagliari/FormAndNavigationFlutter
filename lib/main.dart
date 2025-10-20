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
    final argsSet = ModalRoute.of(context)?.settings.arguments as Set<User>?;

    final User receivedUser = argsSet!.first;
    UserDataStorage.allUsers.add(receivedUser);
    final List<User> allUsers = UserDataStorage.allUsers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuarios cadastrados'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: allUsers.length,
                itemBuilder: (context, index) {
                  final user = allUsers[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text(user.nome[0])),
                    title: Text(user.nome),
                    subtitle: Text(user.email),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserDataStorage {
  static final List<User> allUsers = [];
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
                                  User(
                                    nome: nameInput.text,
                                    email: emailInput.text,
                                  ),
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

class User {
  final String nome;
  final String email;

  const User({required this.nome, required this.email});
}
