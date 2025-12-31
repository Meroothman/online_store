import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_store/core/app_images.dart';
import 'package:online_store/core/theme/app_styles.dart';
import 'package:online_store/feature/auth/cubit/appauth_cubit.dart';
import 'package:online_store/feature/home/presentation/screens/home_screen.dart';
import 'package:online_store/feature/auth/presentation/screens/signup_screen.dart';
import 'package:online_store/core/widget/custom_button.dart';
import 'package:online_store/feature/auth/presentation/widgets/custom_row_data.dart';
import 'package:online_store/core/widget/custom_text_feild.dart';

class Login extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppauthCubit, AppauthState>(
      listener: (context, state) {
        if (state is AppauthSuccess) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => HomeScreen()),
          );
        }
        if (state is AppauthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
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
                    Text("Loging", style: AppStyles.headlineLarge),
                    Text(
                      "Enter your emails and password",
                      style: AppStyles.bodyMedium,
                    ),
                    SizedBox(height: 50),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      spacing: 30,
                      children: [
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
                        Text("Forgot Password", style: AppStyles.bodyLarge),
                        state is AppauthLoading
                            ? Center(child: CircularProgressIndicator())
                            : CustomButton(
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    BlocProvider.of<AppauthCubit>(
                                      context,
                                    ).login(
                                      email: emailController.text,
                                      password: passwordController.text,
                                    );
                                  }
                                },
                                text: "Login",
                              ),
                        CustomRowData(
                          text: "Don't have an account ?",
                          textButton: "Sign Up",
                          screenName: SignupScreen(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
