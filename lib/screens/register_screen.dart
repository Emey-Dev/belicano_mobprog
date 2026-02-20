import 'package:belicano_mobprog/constants.dart';
import 'package:belicano_mobprog/widgets/custom_font.dart';
import 'package:belicano_mobprog/widgets/custom_inkwell_button.dart';
import 'package:belicano_mobprog/widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_dialogs.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController mobilenumController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

  bool _isPasswordVisible = false; // Enhancement #1 - LabAct5 *****

  void register() {
    // TODO: Create your own validation
    final firstName = firstnameController.text.trim();
    final lastName = lastnameController.text.trim();
    final mobile = mobilenumController.text.trim();
    final username = usernameController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmpasswordController.text;

    // All fields validation - Enhancement #2 - LabAct5  *****
    if (firstName.isEmpty ||
        lastName.isEmpty ||
        mobile.isEmpty ||
        username.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      customDialog(
        context,
        title: 'Required Fields',
        content: 'All fields are required to continue.',
      );
      return;
    }

    // First Name validation - Enhancement #2 - LabAct5  *****
    if (firstName.isEmpty) {
      customDialog(
        context,
        title: 'Invalid First Name',
        content: 'First name cannot be empty.',
      );
      return;
    }
    final fNameRegex = RegExp(r'^[a-zA-Z ]+$');
    if (!fNameRegex.hasMatch(firstName)) {
      customDialog(
        context,
        title: 'Invalid First Name',
        content: 'Please input a valid Name.',
      );
      return;
    }

    // Last Name validation - Enhancement #2 - LabAct5  *****
    if (lastName.isEmpty) {
      customDialog(
        context,
        title: 'Invalid Last Name',
        content: 'Last name cannot be empty.',
      );
      return;
    }
    final lNameRegex = RegExp(r'^[a-zA-Z ]+$');
    if (!lNameRegex.hasMatch(lastName)) {
      customDialog(
        context,
        title: 'Invalid Last Name',
        content: 'Last name must contain letters only.',
      );
      return;
    }

    // Mobile Number validation - Enhancement #2 - LabAct5  *****
    if (mobile.isEmpty) {
      customDialog(
        context,
        title: 'Invalid Mobile Number',
        content: 'Mobile number cannot be empty.',
      );
      return;
    }
    if (!RegExp(r'^\d+$').hasMatch(mobile)) {
      customDialog(
        context,
        title: 'Invalid Mobile Number',
        content: 'The mobile number must contain only numbers.',
      );
      return;
    }
    if (mobile.length != 11) {
      customDialog(
        context,
        title: 'Invalid Mobile Number',
        content: 'The mobile number must be exactly 11 digits.',
      );
      return;
    }

    // Username validation - Enhancement #2 - LabAct5  *****
    if (username.isEmpty) {
      customDialog(
        context,
        title: 'Invalid Username',
        content: 'Username cannot be empty.',
      );
      return;
    }

    // Password validation - Enhancement #2 - LabAct5  *****
    if (password.isEmpty) {
      customDialog(
        context,
        title: 'Invalid Password',
        content: 'Password cannot be empty.',
      );
      return;
    }
    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
    );
    if (!passwordRegex.hasMatch(password)) {
      customDialog(
        context,
        title: 'Weak Password',
        content:
            'Password should be 8 characters, a mixture of letter'
            'and numbers consisting of at least one special character'
            'with Uppercase and Lowercase letters.',
      );
      return;
    }

    // Confirm Password validation - Enhancement #2 - LabAct5  *****
    if (confirmPassword.isEmpty) {
      customDialog(
        context,
        title: 'Confirm Password',
        content: 'Please confirm your password.',
      );
      return;
    }
    if (password != confirmPassword) {
      customDialog(
        context,
        title: 'Password Mismatch',
        content: 'Passwords do not match.',
      );
      return;
    }

    // When all validations pass - Enhancement #2 - LabAct5  *****
    customDialog(
      context,
      title: 'Success',
      content: 'Registration completed successfully!',
    );

    // Clear after successful registration - Enhancement #2 - LabAct5  *****
    firstnameController.clear();
    lastnameController.clear();
    mobilenumController.clear();
    usernameController.clear();
    passwordController.clear();
    confirmpasswordController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: ScreenUtil().screenHeight,
          width: ScreenUtil().screenWidth,
          padding: EdgeInsets.fromLTRB(
            ScreenUtil().setWidth(25),
            ScreenUtil().setHeight(40),
            ScreenUtil().setWidth(25),
            ScreenUtil().setHeight(10),
          ),
          child: Column(
            children: [
              SizedBox(height: ScreenUtil().setHeight(25)),
              CustomFont(
                text: 'Register Here',
                fontSize: ScreenUtil().setSp(50),
                fontWeight: FontWeight.bold,
                color: FB_DARK_PRIMARY,
              ),
              SizedBox(height: ScreenUtil().setHeight(25)),
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: null,
                hintText: 'First name',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: firstnameController,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: null,
                hintText: 'Last name',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: lastnameController,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomTextFormField(
                maxLength: 11,
                keyboardType: TextInputType.number,
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: null,
                hintText: 'Mobile Number',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: mobilenumController,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomTextFormField(
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: null,
                hintText: 'Username',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: usernameController,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomTextFormField(
                isObscure:
                    !_isPasswordVisible, // Enhancement #1 - LabAct5 *****
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: null,
                hintText: 'Password',
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: passwordController,
                // Enhancement #1 - LabAct5 *****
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
              SizedBox(height: ScreenUtil().setHeight(10)),
              Text(
                '(Password should be 8 characters, a mixture of letter and numbers consisting of at least one special character with Uppercase and Lowercase letters.)',
                style: TextStyle(
                  color: Colors.black45,
                  fontSize: ScreenUtil().setSp(10),
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomTextFormField(
                isObscure:
                    !_isPasswordVisible, // Enhancement #1 - LabAct5 *****
                hintText: 'Confirm Password',
                height: ScreenUtil().setHeight(10),
                width: ScreenUtil().setWidth(10),
                onSaved: null,
                fontColor: null,
                validator: (value) => null,
                hintTextSize: ScreenUtil().setSp(15),
                fontSize: ScreenUtil().setSp(15),
                controller: confirmpasswordController,
                // Enhancement #1 - LabAct5 *****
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
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'You have an account? ',
                    style: TextStyle(
                      color: Colors.black45,
                      fontSize: ScreenUtil().setSp(15),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.popAndPushNamed(context, '/login'),
                    child: Text(
                      'Login here',
                      style: TextStyle(
                        color: FB_DARK_PRIMARY,
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomInkwellButton(
                onTap: () => register(),
                height: ScreenUtil().setHeight(45),
                width: ScreenUtil().screenWidth,
                fontSize: ScreenUtil().setSp(15),
                fontWeight: FontWeight.bold,
                buttonName: 'Submit',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
