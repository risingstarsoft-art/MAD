import 'package:flutter/material.dart';
import 'package:myfirebaseauth/signup.dart';
import 'firebase_auth_service.dart';   // import your service file

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SignInPageState();
}

class _SignInPageState extends State<Signin> {
  String temp="";
  TextEditingController _ctl_email = TextEditingController();
  TextEditingController _ctl_pass = TextEditingController();

  bool loading = false;

  void SignInLocal() async {
    setState(() => loading = true);

    final user = await signIn(_ctl_email.text.trim(), _ctl_pass.text.trim());

    setState(() => loading = false);

    if (user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login successful")),
      );

      // Navigate if needed
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Failed")),
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SignIn")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _ctl_email,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _ctl_pass,
              decoration: const InputDecoration(
                labelText: "Password",
              ),
              obscureText: true,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: loading ? null : SignInLocal,
                  child: Text("Login"))
            ),
            TextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpPage()));
            }, child: Text("Signup"))
          ],
        ),
      ),
    );
  }
}
