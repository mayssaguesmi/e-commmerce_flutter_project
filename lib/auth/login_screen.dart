import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/auth/signup_screen.dart';
import 'package:flutter_application/screens/nav_bar_screen.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,  // Fond blanc pour un look épuré
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _header(),
              SizedBox(height: 40),
              _inputField(context),
              SizedBox(height: 20),
              _forgetPassword(),
              _signUp(context),
            ],
          ),
        ),
      ),
    );
  }

  _header() {
    return Column(
      children: const [
        Text(
          "Welcome Back !!",
          style: TextStyle(
              fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFFAA4437)),  // Nouvelle couleur
        ),
        SizedBox(height: 10),
        Text(
          "Enter your credentials to login",
          style: TextStyle(fontSize: 16, color: Color(0xFFAA4437)),  // Nouvelle couleur
        ),
      ],
    );
  }

  _inputField(BuildContext context) {
    final TextEditingController _emailController = TextEditingController();
    final TextEditingController _passwordController = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _emailController,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            hintText: "Email",
            fillColor: Color(0xFFB0E6D3),
            filled: true,
            prefixIcon: Icon(Icons.email, color: Color(0xFFAA4437)),  // Nouvelle couleur
          ),
        ),
        SizedBox(height: 20),
        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            hintText: "Password",
            fillColor: Color(0xFFB0E6D3),
            filled: true,
            prefixIcon: Icon(Icons.lock, color: Color(0xFFAA4437)),  // Nouvelle couleur
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () async {
            try {
              UserCredential userCredential = await FirebaseAuth.instance
                  .signInWithEmailAndPassword(
                    email: _emailController.text.trim(),
                    password: _passwordController.text.trim(),
                  );

              // Si la connexion est réussie, redirigez l'utilisateur vers la page d'accueil
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => BottomNavBar()),
              );
            } on FirebaseAuthException catch (e) {
              String errorMessage = 'An error occurred';
              if (e.code == 'user-not-found') {
                errorMessage = 'No user found for that email.';
              } else if (e.code == 'wrong-password') {
                errorMessage = 'Wrong password provided.';
              }
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Login Failed'),
                  content: Text(errorMessage),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK'),
                    ),
                  ],
                ),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFAA4437),  // Nouvelle couleur
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: StadiumBorder(),
          ),
          child: Text(
            "Login",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
      ],
    );
  }

  _forgetPassword() {
    return TextButton(
      onPressed: () => {},  // Ajoutez la fonctionnalité de réinitialisation du mot de passe ici
      child: Text(
        "Forgot password?",
        style: TextStyle(color: Color(0xFFAA4437), fontWeight: FontWeight.bold),  // Nouvelle couleur
      ),
    );
  }

  _signUp(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Don't have an account? "),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignUpPage()),
            );
          },
          child: Text(
            "Sign Up",
            style: TextStyle(color: Color(0xFFAA4437), fontWeight: FontWeight.bold),  // Nouvelle couleur
          ),
        ),
      ],
    );
  }
}
