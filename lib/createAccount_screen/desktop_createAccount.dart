import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class desktop_createAccount extends StatefulWidget {
  const desktop_createAccount({super.key});

  @override
  State<desktop_createAccount> createState() => _desktop_createAccountState();
}

class _desktop_createAccountState extends State<desktop_createAccount> {
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    TextEditingController name = TextEditingController();
    TextEditingController phone = TextEditingController();
    TextEditingController P1phone = TextEditingController();
    TextEditingController P2phone = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController home = TextEditingController();
    return Scaffold(
        body:Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [Container(
                width: screenSize.width,
                height: screenSize.height,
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
                child:
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                            child: Container(
                                width: screenSize.width*0.3,
                                height: screenSize.height*0.7,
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        height: screenSize.height*0.08,
                                        width: screenSize.width*0.25,
                                        child: TextField(
                                          controller: name,
                                          style: TextStyle(color: Colors.white),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(color: Colors.white),
                                            hintText: 'الاسم ثلاثي',
                                            //prefixIcon: Icon(Icons.account_circle,color:Color(0xFF2979FF),),
                                            fillColor: Color(0xFF2C2C2C),
                                            filled: true,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                          ),
                                        ),),
                                      SizedBox(
                                        height: screenSize.height*0.08,
                                        width: screenSize.width*0.25,
                                        child: TextField(
                                          controller: email,
                                          style: TextStyle(color: Colors.white),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(color: Colors.white),
                                            hintText: 'الايمال',
                                            //prefixIcon: Icon(Icons.account_circle,color:Color(0xFF2979FF),),
                                            fillColor: Color(0xFF2C2C2C),
                                            filled: true,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                          ),
                                        ),),
                                      SizedBox(
                                        height: screenSize.height*0.08,
                                        width: screenSize.width*0.25,
                                        child :TextField(
                                          controller: phone,
                                          style: TextStyle(color: Colors.white),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(color: Colors.white),
                                            hintText: 'رقم الهاتف',
                                            //prefixIcon: const Icon(Icons.admin_panel_settings_sharp,color:Color(0xFF2979FF)),
                                            fillColor: Color(0xFF2C2C2C),
                                            filled: true,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                          ),
                                        ),),
                                      SizedBox(
                                        height: screenSize.height*0.08,
                                        width: screenSize.width*0.25,
                                        child :TextField(
                                          controller: P1phone,
                                          style: TextStyle(color: Colors.white),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(color: Colors.white),
                                            hintText: 'رقم هاتف ولي الامر 1',
                                           // prefixIcon: const Icon(Icons.admin_panel_settings_sharp,color:Color(0xFF2979FF)),
                                            fillColor: Color(0xFF2C2C2C),
                                            filled: true,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                          ),
                                        ),),
                                      SizedBox(
                                        height: screenSize.height*0.08,
                                        width: screenSize.width*0.25,
                                        child :TextField(
                                          controller: P2phone,
                                          style: TextStyle(color: Colors.white),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(color: Colors.white),
                                            hintText: 'رقم هاتف ولي الامر 2',
                                            //prefixIcon: const Icon(Icons.admin_panel_settings_sharp,color:Color(0xFF2979FF)),
                                            fillColor: Color(0xFF2C2C2C),
                                            filled: true,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                          ),
                                        ),),
                                      SizedBox(
                                        height: screenSize.height*0.08,
                                        width: screenSize.width*0.25,
                                        child :TextField(
                                          controller: home,
                                          style: TextStyle(color: Colors.white),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(color: Colors.white),
                                            hintText: 'عنوان السكن',
                                            //prefixIcon: const Icon(Icons.admin_panel_settings_sharp,color:Color(0xFF2979FF)),
                                            fillColor: Color(0xFF2C2C2C),
                                            filled: true,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(40),
                                            ),
                                          ),
                                        ),),
                                      SizedBox(height: 20,),
                                      MaterialButton(
                                        onPressed: () async {
                                          String whatsappNumber = "+201212173577";
                                          String message = "طلب انشاء حساب \n"
                                              "الاسم: ${name.text}\n"
                                              "الايمال: ${email.text}\n"
                                              "رقم الهاتف: ${phone.text}\n"
                                              "رقم هاتف ولي الامر 1: ${P1phone.text}\n"
                                              "رقم هاتف ولي الامر 2: ${P2phone.text}\n"
                                              "عنوان السكن: ${home.text}";

                                          var encodedMessage = Uri.encodeComponent(message);
                                          Uri url = Uri.parse("https://wa.me/$whatsappNumber?text=$encodedMessage");

                                          if (await canLaunchUrl(url)) {
                                            await launchUrl(url, mode: LaunchMode.externalApplication);
                                          }
                                        },
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)) ,
                                        color: Color(0xFF002288),
                                        textColor: Colors.white,
                                        minWidth: screenSize.width*0.1,
                                        height: screenSize.height*0.06,
                                        child: Text("طلب انشاء حساب", style: TextStyle(fontSize: 16)),
                                      ),
                                    ])
                            )
                        ),
                      ),SizedBox(width: screenSize.width*0.25,),
        Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("const/assets/Logo.png",),
              SizedBox(height: screenSize.height*0.03,),
              Container(
                width: 80, // عرض منطقة التوهج
                height: 10, // ارتفاع بسيط ليعطي شكلاً بيضاوياً
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.elliptical(180, 15)),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF2979FF).withOpacity(0.6), // اللون الأزرق الساطع مع شفافية
                      blurRadius: 50, // كلما زاد الرقم زاد انتشار التوهج
                      spreadRadius: 20, // مدى كثافة اللون في المركز
                    ),
                  ],
                ),
              ),
                   ]) ])),
                ]
            ),



    );
  }
}
