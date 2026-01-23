import 'package:chatapp/models/UserModel.dart';
import 'package:chatapp/screens/Homepage.dart';
import 'package:chatapp/screens/Signup.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  var emailc = TextEditingController();
  var passc = TextEditingController();
  bool isLoading = false;

  void login(String email, String pass) async {
    if (email.trim().isEmpty || pass.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(new SnackBar(
        content: Text("Email and Password cannot be empty"),
        backgroundColor: Colors.red,
      ));
      return;
    }

    setState(() {
      isLoading = true;
    });

    UserCredential? credential;
    try {
      credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email.trim(), password: pass.trim());
    } on FirebaseAuthException catch (ex) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(new SnackBar(
        content: Text(ex.message ?? ex.toString()),
        backgroundColor: Colors.red,
      ));
      setState(() {
        isLoading = false;
      });
    }

    if (credential != null) {
      try {
        String uid = credential.user!.uid;
        DocumentSnapshot userData =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        UserModel userModel =
            UserModel.fromMap(userData.data() as Map<String, dynamic>);

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(new SnackBar(
          content: Text('Login Successful'),
          backgroundColor: Colors.blue,
        ));

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
          return Homepage(userModel: userModel, firebaseuser: credential!.user);
        }));
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(new SnackBar(
          content: Text("Error fetching user data: ${e.toString()}"),
          backgroundColor: Colors.red,
        ));
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.symmetric(horizontal: 35),
        child: Center(
          child: SingleChildScrollView(
            child: Column(children: [
              Text(
                'Net Chat',
                style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 35,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                controller: emailc,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Email'),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                controller: passc,
                obscureText: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) {
                  if (!isLoading) {
                    login(emailc.text.toString(), passc.text.toString());
                  }
                },
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Password'),
              ),
              SizedBox(height: 30),
              SizedBox(
                  width: 120,
                  height: 40,
                  child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              login(
                                  emailc.text.toString(), passc.text.toString());
                            },
                      child: isLoading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text('Login')))
            ]),
          ),
        ),
      )),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "If you Don't have an Account😥",
              style: TextStyle(
                fontSize: 20,
                color: Colors.red,
              ),
            ),
            SizedBox(
              height: 30,
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      return Signup();
                    }));
                  },
                  child: Text('Sign Up')),
            )
          ],
        ),
      ),
    );
  }
}
