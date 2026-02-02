import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:skillia/createAccount_screen/createAccount_page.dart';
import 'package:skillia/home_screen/home_page.dart';

class mobile_login extends StatefulWidget {
  const mobile_login({super.key});
  @override
  State<mobile_login> createState() => _mobile_loginState();
}

class _mobile_loginState extends State<mobile_login> {
  String? errorMessageCode;
  String? errorMessagePassword;
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final TextEditingController code =TextEditingController();
    final TextEditingController password =TextEditingController();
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
                Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset("const/assets/Logo.png",height: screenSize.height*0.3,),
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
                          ]
                      ),
                      SizedBox(height: screenSize.height*0.1,),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                            child: Container(
                                width: screenSize.width*0.75,
                                height: screenSize.height*0.4,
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
                                        width: screenSize.width*0.6,
                                        child: TextField(
                                          style: TextStyle(color: Colors.white),
                                          controller: code,
                                          decoration: InputDecoration(
                                            errorText: errorMessageCode,
                                            hintStyle: TextStyle(color: Colors.white),
                                            hintText: 'ادخل الكود',
                                            prefixIcon: Icon(Icons.account_circle,color:Color(0xFF2979FF),),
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
                                      //Container(height:screenSize.height*0.01),
                                      SizedBox(
                                        height: screenSize.height*0.08,
                                        width: screenSize.width*0.6,
                                        child :TextField(
                                          style: TextStyle(color: Colors.white),
                                          controller: password,
                                          obscureText: true,
                                          decoration: InputDecoration(
                                            errorText: errorMessagePassword,
                                            hintText: 'ادخل كلمة المرور',
                                            hintStyle: TextStyle(color: Colors.white),
                                            prefixIcon: const Icon(Icons.admin_panel_settings_sharp,color:Color(0xFF2979FF)),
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
                                      SizedBox(height: 15,),
                                      MaterialButton(
                                        onPressed: () {
                                          setState(() {
                                            if (code.text !='260121000' ){
                                              errorMessageCode = 'هذا الكود خطا';
                                              errorMessagePassword = null ;
                                            }else if (password.text != '01212173577'){
                                              errorMessagePassword = 'كلمة المرور خطا';
                                              errorMessageCode = null ;
                                            }else{
                                              errorMessageCode = null ;
                                              errorMessagePassword = null ;
                                              Navigator.push(context, MaterialPageRoute(builder: (context) => home_page()));
                                            }
                                          });
                                        },
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)) ,
                                        color: Color(0xFF002288),
                                        textColor: Colors.white,
                                        minWidth: screenSize.width*0.3,
                                        height: screenSize.height*0.05,
                                        child: Text("تسجيل الدخول", style: TextStyle(fontSize: 15)),
                                      ),
                                      SizedBox(height: 10,),
                                      MaterialButton(
                                        onPressed: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => createAccount_page()));
                                        },
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)) ,
                                        color: Color(0xFF002288),
                                        textColor: Colors.white,
                                        minWidth: screenSize.width*0.3,
                                        height: screenSize.height*0.05,
                                        child: Text("طلب انشاء حساب", style: TextStyle(fontSize: 15)),
                                      )]))
                        ),
                      ),
                    ]) )])
    );
  }
}

