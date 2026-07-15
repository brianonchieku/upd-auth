import 'package:flutter/material.dart';
import 'package:node_auth/pages/home_page.dart';
import 'package:node_auth/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import '../components/my_button.dart';
import '../components/my_textfield.dart';
import '../components/square_tile.dart';

class LoginPage extends StatefulWidget {
  void Function()? onTap;
  LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /*void signUserIn() async{

    showDialog(
        context: context,
        builder: (context){
          return Center(
            child: CircularProgressIndicator(),
          );
        }
    );

    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text
      );
      Navigator.pop(context);
    } on FirebaseAuthException catch (e){
      Navigator.pop(context);
      showErrorMessage(e.code);
    }

  }

  void showErrorMessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message))
    );
  }*/


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: Consumer<AuthProvider>(
            builder: (context, auth, child){
              return SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 50,),
                    Icon(Icons.lock, size: 100,),
                    SizedBox(height: 50,),
                    Text(
                      'Welcome back you\'ve been missed',
                      style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 16
                      ),
                    ),
                    SizedBox(height: 25,),
                    MyTextField(
                      controller: emailController,
                      hintText: 'email',
                      obscureText: false,
                    ),
                    SizedBox(height: 10,),
                    MyTextField(
                      controller: passwordController,
                      hintText: 'password',
                      obscureText: true,
                    ),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'forgot password?',
                            style: TextStyle(
                                color: Colors.grey[600]
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 25,),
                    /*MyButton(
                      onTap: signUserIn,
                      text: 'Sign In',
                    ),*/
                    SizedBox(height: 50,),
                    ElevatedButton(
                      onPressed: auth.isLoading
                          ? null
                          : () async {

                        try {

                          await auth.login(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          );

                          if (!mounted) return;

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => HomePage(),
                            ),
                          );

                        } catch (e) {

                          if (!mounted) return;

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                e.toString(),
                              ),
                            ),
                          );
                        }
                      },
                      child: const Text("Login"),
                    ),
                    if (auth.isLoading) ...[
                      const SizedBox(height: 20),
                      const CircularProgressIndicator(),
                    ],
                    SizedBox(height: 20,),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          Expanded(
                              child: Divider(
                                thickness: 0.5,
                                color: Colors.grey[400],
                              )
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Or continue with',
                              style: TextStyle(color: Colors.grey[700]),
                            ),
                          ),
                          Expanded(
                              child: Divider(
                                thickness: 0.5,
                                color: Colors.grey[400],
                              )
                          ),

                        ],
                      ),
                    ),
                    SizedBox(height: 50,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SquareTile(
                          imagePath: 'lib/assets/google.png',
                        ),
                        SizedBox(width: 10,),
                        SquareTile(
                          imagePath: 'lib/assets/apple.png',
                        ),

                      ],
                    ),
                    SizedBox(height: 50,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Not a member?',
                          style: TextStyle(
                              color: Colors.grey[700]
                          ),
                        ),
                        SizedBox(width: 4,),
                        GestureDetector(
                          onTap: widget.onTap ,
                          child: Text(
                            'Register now',
                            style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
