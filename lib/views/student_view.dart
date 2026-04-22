// ignore_for_file: deprecated_member_use

import 'package:assignment2/models/student_model.dart';
import 'package:flutter/material.dart';

class StudentView extends StatefulWidget {
  const StudentView({super.key});

  @override
  State<StudentView> createState() => _StudentViewState();
}

class _StudentViewState extends State<StudentView> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();

  String department = "Computing";
  String gender = "Male";

  List<StudentModel> students = [];

  final List<String> departments = [
    "Ethical",
    "AI",
    "Computing",
    "Computer Engineer",
  ];

  void saveStudent() {
    setState(() {
      students.add(
        StudentModel(
          fullName: nameController.text,
          age: int.parse(ageController.text),
          department: department,
          gender: gender,
        ),
      );

      nameController.clear();
      ageController.clear();
      department = "BCA";
      gender = "Male";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Full Name",
              ),
            ),

            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Age",
              ),
            ),

            const SizedBox(height: 10),

            DropdownButton<String>(
              value: department,
              isExpanded: true,
              items: departments.map((dep) {
                return DropdownMenuItem(
                  value: dep,
                  child: Text(dep),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  department = value!;
                });
              },
            ),

            Row(
              children: [
                Radio(
                  value: "Male",
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                const Text("Male"),

                Radio(
                  value: "Female",
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                const Text("Female"),
              ],
            ),

            ElevatedButton(
              onPressed: saveStudent,
              child: const Text("Save"),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final student = students[index];

                  return Card(
                    child: ListTile(
                      title: Text(student.fullName),
                      subtitle: Text(
                        "Age: ${student.age}, "
                        "Department: ${student.department}, "
                        "Gender: ${student.gender}",
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}