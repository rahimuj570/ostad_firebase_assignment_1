import 'package:firebase_assignment_1/home.dart';
import 'package:flutter/material.dart';

class FirebaseAssignment1 extends StatefulWidget {
  const FirebaseAssignment1({super.key});

  @override
  State<FirebaseAssignment1> createState() => _FirebaseAssignment1State();
}

class _FirebaseAssignment1State extends State<FirebaseAssignment1> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Home());
  }
}
