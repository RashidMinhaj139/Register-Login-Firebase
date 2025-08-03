import 'package:class_24_first_firebase/UI/home.dart';
import 'package:class_24_first_firebase/UI/register1.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Login1 extends StatefulWidget {
  const Login1({super.key});

  @override
  State<Login1> createState() => _Login1State();
}

class _Login1State extends State<Login1> {
  var username = TextEditingController();
  var password = TextEditingController();
  bool loader = false;
  loginUser() async {
    try {
      loader = true;
      setState(() {});
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: username.text,
        password: password.text,
      );

      print('Login successfully');
      Navigator.push(context, MaterialPageRoute(builder: (builder) => Home()));
    } on FirebaseAuthException catch (e) {
      loader = false;
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.pink,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 40,
              width: 300,
              child: TextField(
                controller: username,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(10),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 40,
              width: 300,
              child: TextField(
                controller: password,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(10),

                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),

            SizedBox(
              height: 40,
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  loginUser();
                },
                child: Text('Login', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: BeveledRectangleBorder(),
                ),
              ),
            ),
            SizedBox(height: 10),
            InkWell(
              child: Text(
                'Already have an account?',
                style: TextStyle(fontSize: 13),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => Register1()),
                );
              },
            ),
            Visibility(visible: loader, child: CircularProgressIndicator()),
          ],
        ),
      ),
    );
  }
}
