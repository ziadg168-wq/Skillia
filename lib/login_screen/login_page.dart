import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

import 'desktop_login.dart';
import 'mobil_login.dart';

class login_page extends StatefulWidget {
  const login_page({super.key});

  @override
  State<login_page> createState() => _login_pageState();
}

class _login_pageState extends State<login_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:ScreenTypeLayout.builder(
        mobile: (context) =>mobile_login(),
        desktop: (context) => desktop_login(),
      )
    );
  }
}
