import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_store/core/cache/cache_user_repo.dart';
import 'package:online_store/feature/auth/cubit/appauth_cubit.dart';
import 'package:online_store/feature/cart/cubit/cart/cart_cubit.dart';
import 'package:online_store/feature/home/cubit/product_cubit.dart';
import 'package:online_store/feature/home/presentation/screens/home_screen.dart';
import 'package:online_store/feature/auth/presentation/screens/on_board_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheUserRepo.init();
  await Supabase.initialize(
    url: "https://miubatxdqoujuggteuth.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1pdWJhdHhkcW91anVnZ3RldXRoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY5NDU0MDYsImV4cCI6MjA4MjUyMTQwNn0.YBzcE4639rG6WmPDCou5aY2NZ2P9xFUA2_f1mggBGGw",
  );

  runApp(const OnlineStore());
}

class OnlineStore extends StatelessWidget {
  const OnlineStore({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final bool isLoggin = CacheUserRepo.isLoggedIn();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AppauthCubit()),
        BlocProvider(create: (context) => ProductCubit()..getAllProducts()),
        BlocProvider(create: (context) => CartCubit()..getCartItems()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Online Store',
        home: isLoggin ? HomeScreen() : OnBoardScreen(),
      ),
    );
  }
}
