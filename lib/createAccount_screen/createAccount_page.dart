import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:skillia/createAccount_screen/desktop_createAccount.dart';
import 'package:skillia/createAccount_screen/mobil_createAccount.dart';

class createAccount_page extends StatefulWidget {
  const createAccount_page({super.key});

  @override
  State<createAccount_page> createState() => _createAccount_pageState();
}

class _createAccount_pageState extends State<createAccount_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenTypeLayout.builder(
        mobile: (context) => mobile_createAccount(),
        desktop: (context) => desktop_createAccount(),
      ),
    );
  }
}
