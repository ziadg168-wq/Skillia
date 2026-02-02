import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:skillia/teacher_screen/teacher_page.dart';

import '../teacher_screen/mobile_teacher.dart';

class mobile_home extends StatefulWidget {
  const mobile_home({super.key});

  @override
  State<mobile_home> createState() => _mobile_homeState();
}

class _mobile_homeState extends State<mobile_home> {
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    List<Map> teacher = [
      {
        "name" : "المدرس 1",
        "photo" : "const/assets/t.png",
        "years" : ["الصف الاول الثانوي ", "الصف الثاني الثانوي" ,"الصف الثالث الثانوي"],
        "subject" : "مادة اللغة العربية"
      },
      {
        "name" : "المدرس 2",
        "photo" : "const/assets/t.png",
        "years" : [ "الصف الثاني الثانوي" ,"الصف الثالث الثانوي"],
        "subject" : "مادة اللغة العربية"
      },
      {
        "name" : "المدرس 3",
        "photo" : "const/assets/t.png",
        "years" : ["الصف الاول الثانوي "],
        "subject" : " مادة البرمجة"
      },
      {
        "name" : "المدرس 4",
        "photo" : "const/assets/t.png",
        "years" : ["الصف الاول الثانوي ", "الصف الثاني الثانوي" ,"الصف الثالث الثانوي"],
        "subject" : "مادة الحساب"
      },
      {
        "name" : "المدرس 5",
        "photo" : "const/assets/t.png",
        "years" : ["الصف الاول الثانوي ", "الصف الثاني الثانوي" ,"الصف الثالث الثانوي"],
        "subject" : "Math"
      },
      {
        "name" : "المدرس 6",
        "photo" : "const/assets/t.png",
        "years" : ["الصف الاول الثانوي ", "الصف الثاني الثانوي" ,"الصف الثالث الثانوي"],
        "subject" : "اللغة العربية"
      },
      {
        "name" : "المدرس 7",
        "photo" : "const/assets/t.png",
        "years" : ["الصف الاول الثانوي ", "الصف الثاني الثانوي" ,],
        "subject" : "اللغة العربية"
      },

    ];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar:AppBar(
          title: Image.asset("const/assets/logo2.png",height: screenSize.height*0.09,),
          toolbarHeight: screenSize.height*0.1,
          backgroundColor: Colors.white.withOpacity(0.08), // لون شفاف بسيط
          elevation: 0,
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // قوة التضبيب
              child: Container(color: Colors.transparent),
            ),
          )
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF000000), // اللون الأسود الأساسي
              Color(0xFF000033), // أزرق داكن جداً (كحلي)
              Color(0xFF001F3F), // درجة أزرق أفتح قليلاً للزاوية
            ],
            stops: [0.6, 0.8, 1.0],
          ),
        ),
        padding: EdgeInsets.all(20),
        child:
        GridView.builder(
            itemCount: teacher.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 40,
                crossAxisSpacing: 40,
                mainAxisExtent: screenSize.height*0.5
            ),
            itemBuilder: (context , index){
              return  InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => teacher_page(
                      years:teacher[index]["years"],
                      teacher: teacher,
                      name: teacher[index]["name"],
                      photo: teacher[index]["photo"],
                      subject: teacher[index]["subject"],
                    )));
                  },
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(
                              width: screenSize.width*0.75,
                              height: screenSize.height,
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                  width: 1.5,
                                ),
                              ),
                              child: Column(
                                  children: [
                                    Image.asset("const/assets/t.png", height: screenSize.height*0.3,),
                                    SizedBox(height: screenSize.height*0.06,),
                                    Text(teacher[index]["name"], style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 30,
                                        color: Colors.white
                                    ),)
                                  ]))
                      ))
              );}),
      ),
    );
  }
}
