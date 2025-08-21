import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:get/get.dart';
import 'app/modules/routes/app_pages.dart';

void main() {
  runApp(const MyFlynApp());
}

class MyFlynApp extends StatelessWidget {
  const MyFlynApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(
        fontFamily: 'Pretendard', 
      ),
      title: "My GetX App",
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
