import 'package:flutter/material.dart';
import 'package:online_store/core/app_images.dart';
import 'package:online_store/core/app_styles.dart';
import 'package:online_store/presentation/screens/login.dart';
import 'package:online_store/presentation/widgets/custom_button.dart';
import 'package:online_store/presentation/widgets/custom_row_data.dart';
import 'package:online_store/presentation/widgets/custom_text_feild.dart';

class SignupScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final userNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.authBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(AppImages.logo)),
                SizedBox(height: 50),
                Text("Sign Up", style: AppStyles.headlineLarge),
                Text(
                  "Enter your credentials to continue",
                  style: AppStyles.bodyMedium,
                ),
                SizedBox(height: 50),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: 30,
                  children: [
                    CustomTextFeild(
                      controller: userNameController,
                      labelText: "User Name",
                      maxLines: 1,
                    ),
                    CustomTextFeild(
                      controller: emailController,
                      labelText: "Email",
                      maxLines: 1,
                    ),
                    CustomTextFeild(
                      controller: passwordController,
                      labelText: "Password",
                      isPassword: true,
                    ),
                    CustomButton(onPressed: () {}, text: "Sign Up"),
                    CustomRowData(
                      text: " Already have an account ?",
                      textButton: "Login",
                      screenName: Login(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
