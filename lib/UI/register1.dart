import 'package:class_24_first_firebase/UI/home.dart';
import 'package:class_24_first_firebase/UI/login1.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Register1 extends StatefulWidget {
  const Register1({super.key});

  @override
  State<Register1> createState() => _Login1State();
}

class _Login1State extends State<Register1> {
  var usernameTextbox = TextEditingController();
  var userEmailTextbox = TextEditingController();
  var passwordTextbox = TextEditingController();
  bool isloggin = false;
  registerUser() async {
    try {
      isloggin = true;
      setState(() {});
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: userEmailTextbox.text,
            password: passwordTextbox.text,
          );
      print('User Registered Successfully');

      Navigator.push(context, MaterialPageRoute(builder: (builder) => Home()));
    } on FirebaseAuthException catch (e) {
      bool isloggin = false;

      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register', style: TextStyle(color: Colors.white)),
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
                controller: usernameTextbox,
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
                controller: userEmailTextbox,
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
                controller: passwordTextbox,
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
                onPressed: () async {
                  registerUser();
                },
                child: Text('Register', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: BeveledRectangleBorder(),
                ),
              ),
            ),
            SizedBox(height: 10),
            InkWell(
              child: Text(
                'Login your account?',
                style: TextStyle(fontSize: 13, color: Colors.blue),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => Login1()),
                );
              },
            ),
            Visibility(visible: isloggin, child: CircularProgressIndicator()),
          ],
        ),
      ),
    );
  }
}
