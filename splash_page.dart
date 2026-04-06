import 'package:flutter/material.dart';
import 'home_page.dart';
import 'recovery_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF6A1B4D);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300, width: double.infinity,
              decoration: const BoxDecoration(
                color: purple, 
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(80))
              ),
              child: const Center(child: Text('T', style: TextStyle(color: Colors.white, fontSize: 80, fontWeight: FontWeight.bold))),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                children: [
                  TextField(controller: _userController, decoration: const InputDecoration(labelText: 'Usuário')),
                  TextField(
                    controller: _passController, 
                    obscureText: _isObscure,
                    decoration: InputDecoration(
                      labelText: 'Senha',
                      suffixIcon: IconButton(
                        icon: Icon(_isObscure ? Icons.visibility : Icons.visibility_off),
                        onPressed: () => setState(() => _isObscure = !_isObscure)
                      )
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RecoveryPage())), 
                      child: const Text('Esqueceu a senha?', style: TextStyle(color: purple))
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity, height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: purple), 
                      onPressed: () {
                        if (_userController.text == "admin" && _passController.text == "123") {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                        }
                      }, 
                      child: const Text('ENTRAR', style: TextStyle(color: Colors.white))
                    )
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}