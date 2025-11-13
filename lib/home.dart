import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Student> data = [];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Firebase Assignment 1'),
          backgroundColor: Colors.amber,
        ),
        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('students').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            } else if (snapshot.hasData) {
              data.clear();
              for (QueryDocumentSnapshot<Map<String, dynamic>> q
                  in snapshot.data!.docs) {
                Student tmp = Student(
                  q.id,
                  q.get('name'),
                  int.parse(q.get('rollNumber').toString()),
                  q.get('course'),
                );
                data.add(tmp);
              }
            }
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.separated(
                itemBuilder: (context, index) {
                  Student s = data[index];
                  return ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.amber),
                    trailing: Text(s.id),
                    title: Text(
                      s.name,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Row(
                      children: [
                        Text('Roll: ${s.rollNumber}'),
                        SizedBox(width: 5),
                        Text('||'),
                        SizedBox(width: 5),
                        Text('Course: ${s.course}'),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) => Divider(indent: 12),
                itemCount: data.length,
              ),
            );
          },
        ),
      ),
    );
  }
}

class Student {
  final String id;
  final String name;
  final int rollNumber;
  final String course;

  Student(this.id, this.name, this.rollNumber, this.course);
}
