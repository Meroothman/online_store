import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_store/core/app_images.dart';
import 'package:online_store/core/theme/app_styles.dart';
import 'package:online_store/feature/auth/cubit/appauth_cubit.dart';
import 'package:online_store/feature/auth/presentation/screens/login.dart';
import 'package:online_store/core/widget/custom_button.dart';
import 'package:online_store/feature/home/presentation/screens/add_products.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final user = Supabase.instance.client.auth.currentUser;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppauthCubit, AppauthState>(
      listener: (context, state) {
        if (state is AppauthSuccess) {
          Navigator.of(
            context,
          ).pushReplacement(MaterialPageRoute(builder: (context) => Login()));
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text("Profile"), centerTitle: true),
          body: Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(AppImages.logo),
                ),
                SizedBox(height: 20),
                Text(
                  user?.userMetadata?["userName"] ?? "name",
                  style: AppStyles.headlineMedium,
                ),
                SizedBox(height: 10),
                Text(
                  user?.userMetadata?["email"] ?? "email@gmail.com",
                  style: AppStyles.bodyMedium,
                ),
                ListTile(
                  leading: Icon(Icons.add),
                  title: Text("Add Product"),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => AddProducts()),
                    );
                  },
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: state is AppauthLoading
                      ? CircularProgressIndicator()
                      : CustomButton(
                          onPressed: () {
                            BlocProvider.of<AppauthCubit>(context).logOut();
                          },
                          text: "Logout",
                        ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}
