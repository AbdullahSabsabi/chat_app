import 'package:chatapp/screens/chat_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../helper/show_snack_bar.dart';
import '../widgets/custom_bottun.dart';
import '../widgets/custom_text_form_field.dart';
import '../screens/register_screen.dart';
import '../constants.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
  static String nameScreen = 'LoginScreen';
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController controllerpassword = TextEditingController();

  String? email;

  String? password;

  bool isloading = false;

  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isloading,
      child: Scaffold(
        body: Form(
          key: formkey,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  kPrimaryColor,
                  Color(0xFF0D47A1),
                  Color(0xFF10227B),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 120,
                        backgroundColor: Colors.white24,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            Klogo,
                          ),
                        ),
                      ).animate().fadeIn(duration: 1500.ms).slideY(begin: -0.2),
                      SizedBox(height: 20),
                      Text(
                        'Chat App',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 40),
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 20),
                            CustomTextFormField(
                              onchanged: (data) {
                                email = data;
                              },
                              ispass: false,
                              hint: 'Email',
                              icon: Icons.email,
                            ),
                            SizedBox(height: 10),
                            CustomTextFormField(
                              onchanged: (data) {
                                password = data;
                              },
                              ispass: true,
                              controller: controllerpassword,
                              hint: 'Password',
                              icon: Icons.lock_outline,
                            ),
                            SizedBox(height: 30),
                            CustomButton(
                                title: 'Login',
                                ontap: () async {
                                  if (formkey.currentState!.validate()) {
                                    isloading = true;
                                    setState(() {});
                                    try {
                                      await loginUser();
                                      Navigator.pushNamed(
                                          context, ChatScreen.nameScreen,
                                          arguments: email);
                                    } on FirebaseAuthException catch (e) {
                                      if (e.code == 'user-not-found') {
                                        showSnackBar(context,
                                            'No user found for that email.');
                                      } else if (e.code == 'wrong-password') {
                                        showSnackBar(context,
                                            'Wrong password provided for that user.');
                                      }
                                    }
                                    isloading = false;
                                    setState(() {});
                                  }
                                }),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Don\'t have an account?',
                                  style: TextStyle(color: Colors.white70),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, RegisterScreen.nameScreen);
                                  },
                                  child: Text(
                                    ' Register',
                                    style: TextStyle(
                                      color: kPrimaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> loginUser() async {
    var auth = FirebaseAuth.instance;
    UserCredential user = await auth.signInWithEmailAndPassword(
        email: email!, password: password!);
    Navigator.pushNamed(context, ChatScreen.nameScreen);
  }
}
