import 'package:flutter/material.dart';
import 'package:task_form_authentication/screens/forgetpassword_screen.dart';
import 'package:task_form_authentication/screens/shared.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

bool isShownPassword = true;
final GlobalKey<FormState> formKey = GlobalKey<FormState>();
final TextEditingController controllerEmail = TextEditingController();
final TextEditingController controllerPassword = TextEditingController();

class _SigninScreenState extends State<SigninScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios_new, size: 16),
                ),
                const SizedBox(width: 10),

                Text(
                  'Back',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 50),
            Text(
              'Sign in',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w700,
                color: Color(0xff4280EF),
              ),
            ),
            Text(
              'Please log in into your account',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 50),

            Form(
              key: formKey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  TextFormField(
                    // ignore: body_might_complete_normally_nullable
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your email';
                      }
                    },
                    controller: controllerEmail,
                    decoration: InputDecoration(
                      suffixIcon: Icon(
                        Icons.done,
                        color: Color(0xff34A353),
                        size: 25,
                        fontWeight: FontWeight.w600,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey, width: 0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),
                  TextFormField(
                    // ignore: body_might_complete_normally_nullable
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your password';
                      }
                    },
                    controller: controllerPassword,
                    obscureText: isShownPassword,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isShownPassword = !isShownPassword;
                          });
                        },
                        icon: Icon(
                          isShownPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 25,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey, width: 0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ForgetpasswordScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'Forgot password?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffF78720),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('successful Sign in'),
                            backgroundColor: Color(0xff4280EF),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: MediaQuery.of(context).size.width,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Color(0xff4280EF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  ContainerSignin(
                    image: 'assets/images/google.png',
                    text: 'Signin With google',
                  ),
                  const SizedBox(height: 15),
                  ContainerSignin(
                    image: 'assets/images/facebook.png',
                    text: 'Signin with facebook',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controllerEmail.clear();
    controllerPassword.clear();
    formKey.currentState!.reset();
    super.dispose();
  }
}
