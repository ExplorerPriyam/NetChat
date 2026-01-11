import 'package:chatapp/models/UserModel.dart';
import 'package:chatapp/screens/CompleteProfile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  var emailc = TextEditingController();
  bool isLoading = false;
  var passc = TextEditingController();
  var cpassc = TextEditingController();

  void signUp(String email, String password) async {
    setState(() {
      isLoading = true;
    });

    UserCredential? credential;
    try {
      credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(e.toString()),
        backgroundColor: Colors.red,
      ));
    }

    if (credential != null) {
      String uid = credential.user!.uid;
      UserModel newuser = UserModel(
          uid: uid,
          email: email,
          fullname: '',
          profilepic: '',
          phoneno: '');

      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .set(newuser.toMap());

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('New User Created'),
          backgroundColor: Colors.blue,
        ));

        Navigator.push(context, MaterialPageRoute(
          builder: (context) {
            return CompleteProfile(
                userModel: newuser, firebaseUser: credential!.user!);
          },
        ));
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ));
      }
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void checkValue() {
    String email = emailc.text.trim();
    String pass = passc.text.trim();
    String cpass = cpassc.text.trim();

    if (email.isEmpty || pass.isEmpty || cpass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please fill all fields'),
        backgroundColor: Colors.red,
      ));
      return;
    }

    if (pass != cpass) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Passwords do not match'),
        backgroundColor: Colors.red,
      ));
      return;
    }

    signUp(email, pass);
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
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Email'),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                controller: passc,
                obscureText: true,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Password'),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                obscureText: true,
                controller: cpassc,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) {
                   if (!isLoading) checkValue();
                },
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Confirm Password'),
              ),
              SizedBox(height: 30),
              SizedBox(
                  width: 120,
                  height: 40,
                  child: ElevatedButton(
                      onPressed: isLoading ? null : () {
                        checkValue();
                      },
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('SignUp')))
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
              "Already have an Account ☺️",
              style: TextStyle(
                fontSize: 20,
                color: Colors.red,
              ),
            ),
            SizedBox(
              height: 30,
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Login')),
            )
          ],
        ),
      ),
    );
    ;
  }
}
