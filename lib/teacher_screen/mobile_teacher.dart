import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:skillia/teacher_screen/teacher_page.dart';

class mobile_teacher extends StatefulWidget {
  final List years ;
  final List<Map> teacher;
  final String name;
  final String photo;
  final String subject;
  const mobile_teacher({super.key ,
    required this.years ,
    required this.teacher ,
    required this.name,
    required this.photo,
    required this.subject,
  });
  @override
  State<mobile_teacher> createState() => _mobile_teacherState();
}

class _mobile_teacherState extends State<mobile_teacher> {
  @override
  void initState(){
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar:AppBar(
            title: Image.asset("const/assets/logo2.png",width: screenSize.width*0.04,),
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
        body:SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child:  Container(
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
                child:  Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: screenSize.height*0.15,),
                        ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                                child: Container(
                                    width: screenSize.width*0.75,
                                    height: screenSize.height*0.5,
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
                                          Image.asset(widget.photo, height: screenSize.height*0.2,),
                                          SizedBox(height: 30,),
                                          Text(widget.name, style: TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 30,
                                              color: Colors.white
                                          ),),
                                          Text(widget.subject , style: TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 30,
                                              color: Colors.white
                                          ),)
                                        ])))),
                        SizedBox(width: screenSize.width*0.4,),
                        SizedBox(
                            width: screenSize.width * 0.5,
                            child:  GridView.builder(
                              itemCount: widget.years.length,
                              shrinkWrap: true,
                              physics: const ClampingScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 1,
                                mainAxisSpacing: 20,
                                mainAxisExtent: screenSize.height*0.04,

                              ),
                              itemBuilder: (context , index){
                                return MaterialButton(
                                  onPressed: () {
                                    //String u=userName.text;
                                    //String p=password.text;
                                    //Navigator.push(context, MaterialPageRoute(builder: (context) => createAccount_page()));
                                  },
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)) ,
                                  color: Color(0xFF002288),
                                  textColor: Colors.white,
                                  minWidth: screenSize.width*0.1,
                                  height: screenSize.height*0.05,
                                  child: Text(widget.years[index] , style: TextStyle(fontSize: 16)),
                                );
                                return null;
                              },
                            )),
                    SizedBox(height: screenSize.height*0.1,),
                    SizedBox(
                        height: screenSize.height*0.4,
                        child: ScrollConfiguration(
                            behavior: ScrollConfiguration.of(context).copyWith(
                              dragDevices: {
                                PointerDeviceKind.touch,
                                PointerDeviceKind.mouse, // السطر ده هو اللي بيفعل السحب بالماوس
                              },
                            ),
                            child:  ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: widget.teacher.length,
                              itemBuilder: (context , index) {
                                return InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context, MaterialPageRoute(builder: (context) =>
                                        teacher_page(
                                          years: widget.teacher[index]["years"],
                                          teacher: widget.teacher,
                                          name: widget.teacher[index]["name"],
                                          photo: widget.teacher[index]["photo"],
                                          subject: widget.teacher[index]["subject"],
                                        )));
                                  },
                                  child: ClipRRect(
                                      borderRadius: BorderRadius.circular(25),
                                      child: BackdropFilter(
                                          filter: ImageFilter.blur(
                                              sigmaX: 15, sigmaY: 15),
                                          child: Container(
                                              width: screenSize.width * 0.5,
                                              height: screenSize.height*0.2,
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
                                                    Image.asset(widget
                                                        .teacher[index]["photo"],height: screenSize.height*0.15,),
                                                    SizedBox(height: 50,),
                                                    Text(widget.teacher[index]["name"],
                                                      style: TextStyle(
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 30,
                                                          color: Colors.white
                                                      ),)
                                                  ])))),
                                );
                              }, separatorBuilder: (BuildContext context, int index) {
                              return SizedBox(width: 20);
                            },)))],
                )
            )
        ));
  }
}
