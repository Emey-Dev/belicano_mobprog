import '../constants.dart';
import '../widgets/custom_inkwell_button.dart';
import '../widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_dialogs.dart';
import 'package:belicano_mobprog/screens/home_screen.dart';
import 'package:flutter/services.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false; // Enhancement #1 - LabAct5 *****

  void login() {
    final username = usernameController.text.trim();
    final password = passwordController.text;

    // Username validation - Enhancement #2 - LabAct5  *****
    if (username.isEmpty) {
      customDialog(
        context,
        title: 'Invalid Username',
        content: 'Please enter your username.',
      );
      return;
    }

    // Password validation - Enhancement #2 - LabAct5  *****
    if (password.isEmpty) {
      customDialog(
        context,
        title: 'Invalid Password',
        content: 'Please enter your password.',
      );
      return;
    }

    // Demo Credentials - Enhancement #2 - LabAct5  *****
    const demoUsername = 'Mark Antonio Belicano';
    const demoPassword = 'Emey_19!';

    if (username != demoUsername || password != demoPassword) {
      customDialog(
        context,
        title: 'Login Failed',
        content: 'Username or password is incorrect.',
      );
      return;
    }
    // Clear after successful login - Enhancement #2 - LabAct5  *****
    usernameController.clear();
    passwordController.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(username: username)),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: ScreenUtil().screenHeight,
          width: ScreenUtil().screenWidth,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: ScreenUtil().screenWidth,
                  height: ScreenUtil().setHeight(40),
                  color: FB_DARK_PRIMARY,
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(25),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/Logo ni Emi.png',
                          width: ScreenUtil().setHeight(250), // Big logo
                          height: ScreenUtil().setHeight(250), // Big logo
                        ),
                        SizedBox(height: ScreenUtil().setHeight(1)),
                        CustomTextFormField(
                          height: ScreenUtil().setHeight(10),
                          width: ScreenUtil().setWidth(10),
                          controller: usernameController,
                          validator: (value) =>
                              value!.isEmpty ? 'Enter your username' : null,
                          onSaved: (value) => usernameController.text = value!,
                          fontSize: ScreenUtil().setSp(15),
                          fontColor: FB_DARK_PRIMARY,
                          hintTextSize: ScreenUtil().setSp(15),
                          hintText: 'Username',
                        ),
                        SizedBox(height: ScreenUtil().setHeight(5)),
                        CustomTextFormField(
                          height: ScreenUtil().setHeight(10),
                          width: ScreenUtil().setWidth(10),
                          controller: passwordController,
                          isObscure:
                              !_isPasswordVisible, // Enhancement #1 - LabAct5 *****
                          validator: (value) =>
                              value!.isEmpty ? 'Enter your password' : null,
                          onSaved: (value) => passwordController.text = value!,
                          fontSize: ScreenUtil().setSp(15),
                          fontColor: FB_DARK_PRIMARY,
                          hintTextSize: ScreenUtil().setSp(15),
                          hintText: 'Password',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ),
                        ),
                        SizedBox(height: ScreenUtil().setHeight(50)),
                        CustomInkwellButton(
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();
                              login(); // Enhancement #2 - LabAct5  *****
                            }
                          },
                          height: ScreenUtil().setHeight(40),
                          width: ScreenUtil().screenWidth,
                          buttonName: 'Login',
                          fontSize: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: ScreenUtil().screenWidth,
                  height: ScreenUtil().setHeight(40),
                  color: FB_DARK_PRIMARY,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'You do not have an account? ',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: ScreenUtil().setSp(15),
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.popAndPushNamed(context, '/register'),
                        child: Text(
                          'Register here',
                          style: TextStyle(
                            color: FB_GOLD,
                            fontSize: ScreenUtil().setSp(15),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}