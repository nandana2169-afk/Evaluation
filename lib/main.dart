import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thexamshun/provider/provider.dart';
import 'package:thexamshun/screens/login.dart';


void main() {
  runApp(const MyWidget());
}
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});
  @override
   Widget build(BuildContext context) {
    return MultiProvider(providers: [ChangeNotifierProvider(create: (_)=>ProfileProvider())],
      child: MaterialApp(debugShowCheckedModeBanner: false, home:Login()));
  }
}
