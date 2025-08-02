import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPwdController = TextEditingController();

  @override
  Future<void> SignUp(
      BuildContext context, String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                "Sign-up successful! Welcome , ${userCredential.user?.email}")),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Sign-up failed : $e")),
      );
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height - 50,
          padding: const EdgeInsets.symmetric(horizontal: 40),
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                children: [
                  SizedBox(
                    height: 60,
                  ),
                  Text(
                    "Create an Account",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 38,
                        color: Color.fromARGB(255, 170, 68, 55)),
                  ),
                  Text("Sign up and start your journey!", style: TextStyle(color: Color.fromARGB(255, 170, 68, 55))),
                ],
              ),
              Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                      hintText: "Full Name",
                      fillColor: Color.fromARGB(255, 170, 68, 55).withOpacity(0.1),
                      filled: true,
                      prefixIcon: Icon(Icons.person, color: Color.fromARGB(255, 170, 68, 55)),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                        hintText: "Email",
                        fillColor: Color.fromARGB(255, 170, 68, 55).withOpacity(0.1),
                        filled: true,
                        prefixIcon: Icon(Icons.email, color: Color.fromARGB(255, 170, 68, 55))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                        hintText: "Password",
                        fillColor: Color.fromARGB(255, 170, 68, 55).withOpacity(0.1),
                        filled: true,
                        prefixIcon: Icon(Icons.lock, color: Color.fromARGB(255, 170, 68, 55))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                    controller: _confirmPwdController,
                    obscureText: true,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                        hintText: "Confirm Password",
                        fillColor: Color.fromARGB(255, 170, 68, 55).withOpacity(0.1),
                        filled: true,
                        prefixIcon: Icon(Icons.lock, color: Color.fromARGB(255, 170, 68, 55))),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  final email = _emailController.text.trim();
                  final password = _passwordController.text.trim();
                  final confirmPwd = _confirmPwdController.text.trim();
                  if (password != confirmPwd) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Passwords do not match")));
                    return;
                  }
                  SignUp(context, email, password);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 170, 68, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
              Center(
                child: Text("OR", style: TextStyle(color: Colors.grey)),
              ),
              Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border.all(color: Color.fromARGB(255, 170, 68, 55)),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextButton(
                  onPressed: () {
                    // Add action here (e.g., Google Sign Up)
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 30.0,
                        width: 30.0,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("assets/gg.png"),
                            fit: BoxFit.cover,
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account ?",
                      style: TextStyle(color: Colors.grey)),
                  TextButton(
                      onPressed: () => {Navigator.pop(context)},
                      child: Text(
                        "Sign In",
                        style: TextStyle(color: Color.fromARGB(255, 170, 68, 55)),
                      ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
