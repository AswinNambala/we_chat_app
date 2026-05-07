import 'dart:developer';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:we_chat_app/presentation/widgets/my_button.dart';
import 'package:we_chat_app/presentation/widgets/my_loading.dart';
import 'package:we_chat_app/presentation/widgets/my_snack_bar.dart';
import 'package:we_chat_app/presentation/widgets/my_text_feild.dart';
import 'package:we_chat_app/presentation/page/home_page.dart';
import 'package:we_chat_app/presentation/page/login_page.dart';
import 'package:we_chat_app/business/service/auth/auth_services.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController conformPasswordCtrl = TextEditingController();

  void registerAccount(BuildContext context) async {
    final auth = AuthService();
    try {
      if (passwordCtrl.text.trim() == conformPasswordCtrl.text.trim()) {
        await auth.signUpWithEmailAndPassword(
            emailCtrl.text.trim(), passwordCtrl.text.trim());
        // ignore: use_build_context_synchronously
        showLoading(context);
        log('register of account completed');
        Navigator.pushReplacement(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (ctx) => const HomePage()));
      } else {
        showAwesomeSnackBar(context,
            title: 'Password not Matching',
            message: 'Try re-entering password',
            colorType: ContentType.warning);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        // ignore: use_build_context_synchronously
        showAwesomeSnackBar(context,
            title: 'Account is available',
            message: 'You have already created an account with same email id',
            colorType: ContentType.success);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: LayoutBuilder(builder: (context, constraint) {
        return Padding(
          padding: const EdgeInsets.all(15),
          child: Center(
            child: SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color:
                              Theme.of(context).colorScheme.surfaceContainer),
                      child: Icon(
                        Icons.person_add,
                        color: Theme.of(context).colorScheme.tertiary,
                        size: 40,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      'Create Account',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 32,
                          color: Theme.of(context).textTheme.bodyLarge!.color),
                    ),
                    Text(
                      'Join our professional community',
                      style: TextStyle(
                          color:
                              Theme.of(context).textTheme.titleMedium!.color),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    AllTextFormField(
                      obscureText: false,
                      controller: emailCtrl,
                      hint: 'Email ID',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        String pattern =
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
                        RegExp regExp = RegExp(pattern);
                        if (!regExp.hasMatch(value)) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    AllTextFormField(
                      obscureText: true,
                      controller: passwordCtrl,
                      hint: 'Enter Password',
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    AllTextFormField(
                      obscureText: true,
                      controller: conformPasswordCtrl,
                      hint: 'Re-enter Password',
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    LiquidSaveButton(
                      buttonText: 'Register',
                      voidFunction: () {
                        if (passwordCtrl.text.isNotEmpty &&
                            conformPasswordCtrl.text.isNotEmpty &&
                            emailCtrl.text.isNotEmpty) {
                          registerAccount(context);
                        } else {
                          showAwesomeSnackBar(context,
                              title: 'Incomplete fields',
                              message: 'Please provide all details',
                              colorType: ContentType.warning);
                        }
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Already have an Account ?'),
                        const SizedBox(
                          width: 5,
                        ),
                        GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (ctx) => const LoginPage()));
                            },
                            child: const Text(
                              'Login Now',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  void showLoading(BuildContext context) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (_) {
          return Center(
            child: myLoadingScreen(context),
          );
        });
  }

  @override
  void dispose() {
    super.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    conformPasswordCtrl.dispose();
  }
}
