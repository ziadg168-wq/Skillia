import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:skillia/teacher_screen/desktop_teacher.dart';
import 'package:skillia/teacher_screen/mobile_teacher.dart';

class teacher_page extends StatefulWidget {
  final List years ;
  final List<Map> teacher;
  final String name;
  final String photo;
  final String subject;
  const teacher_page({super.key ,
    required this.years ,
    required this.teacher ,
    required this.name,
    required this.photo,
    required this.subject,
  });

  @override
  State<teacher_page> createState() => _teacher_pageState();
}

class _teacher_pageState extends State<teacher_page> {
  @override
  void initState(){
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenTypeLayout.builder(
        mobile: (context) => mobile_teacher(years: widget.years, teacher: widget.teacher, name: widget.name, photo: widget.photo, subject: widget.subject),
        desktop: (context) => desktop_teacher(years: widget.years, teacher: widget.teacher, name: widget.name, photo: widget.photo, subject: widget.subject),
      ),
    );
  }
}
