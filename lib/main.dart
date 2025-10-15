import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  final List<Map<String, String>> students = [
    {'name': 'Liam Cruz', 'grade': 'Grade 10'},
    {'name': 'Ava Reyes', 'grade': 'Grade 11'},
    {'name': 'Noah Santos', 'grade': 'Grade 12'},
    {'name': 'Emma Dela Cruz', 'grade': 'Grade 10'},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Student List')),
        body: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];
            return ListTile(
              leading: Icon(Icons.person),
              title: Text(student['name']!),
              subtitle: Text(student['grade']!),
              trailing: TextButton(
                child: Text('Message'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('Message sent to ${student['name']}.'),
                  ));
                },
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('${student['name']} is in ${student['grade']}.'),
                )); 
              },
            );
          },
        ),
      ),
    );
  }
}
