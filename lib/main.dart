import 'package:flutter/material.dart';
//import 'package:guardianpharma/login_page.dart';
//import 'package:guardianpharma/welcome_screen.dart';
//import 'package:guardianpharma/signup_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
//import 'package:guardianpharma/home_page.dart';
//import 'package:guardianpharma/pharmacist_homepage.dart';
import 'package:guardianpharma/regulatoryauthority_homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://olurcwfhisqvllqhmkmz.supabase.co',
    anonKey: 'sb_publishable_KrJ_5b0NGYFmnhOBlOPVtA_PXPjBDzP',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const RegulatoryHome(),
    );
  }
}
