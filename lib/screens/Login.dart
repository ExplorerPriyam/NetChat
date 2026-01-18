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
    if (email.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please enter both email and password'),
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
          email: email, password: pass);
    } on FirebaseAuthException catch (ex) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(ex.message ?? ex.toString()),
        backgroundColor: Colors.red,
      ));
    }

    if (!mounted) return;

    if (credential != null) {
      try {
        String uid = credential.user!.uid;
        DocumentSnapshot userData =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();

        if (!mounted) return;

        // Check if data exists before creating model
        if (userData.data() != null) {
          UserModel userModel =
              UserModel.fromMap(userData.data() as Map<String, dynamic>);

          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Login Successful'),
            backgroundColor: Colors.blue,
          ));

          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
            return Homepage(userModel: userModel, firebaseuser: credential!.user);
          }));
        } else {
           throw Exception("User data not found in Firestore");
        }

      } catch (e) {
         if (!mounted) return;
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Error fetching user data: $e"),
            backgroundColor: Colors.red,
         ));
         setState(() {
           isLoading = false;
         });
      }
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 35),
        child: Center(
          child: SingleChildScrollView(
            child: Column(children: [
              const Text(
                'Net Chat',
                style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 35,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: emailc,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Email'),
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: passc,
                obscureText: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => login(emailc.text.trim(), passc.text.trim()),
                decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Password'),
              ),
              const SizedBox(height: 30),
              SizedBox(
                  width: 120,
                  height: 40,
                  child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              login(emailc.text.trim(), passc.text.trim());
                            },
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Login')))
            ]),
          ),
        ),
      )),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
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
                      return const Signup();
                    }));
                  },
                  child: const Text('Sign Up')),
            )
          ],
        ),
      ),
    );
  }
}
