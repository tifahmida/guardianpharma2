import 'package:flutter/material.dart';
import 'package:guardianpharma/pharmacist_homepage.dart';
import 'package:guardianpharma/regulatoryauthority_homepage.dart';

class HomeRouter extends StatelessWidget {
  final String role;

  const HomeRouter({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    if (role == "pharmacist") {
      return const PharmacistHome();
    } else {
      return const RegulatoryHome();
    }
  }
}
