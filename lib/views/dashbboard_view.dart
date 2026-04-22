import 'package:flutter/material.dart';
import 'palindrome_view.dart';
import 'automorphic_view.dart';
import 'even_odd_view.dart';
import 'armstrong_view.dart';
import 'student_view.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  Widget customButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          child: Text(title),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => page),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            customButton(context, "Palindrome Number", const PalindromeView()),
            customButton(context, "Automorphic Number", const AutomorphicView()),
            customButton(context, "Even Odd Number", const EvenOddView()),
            customButton(context, "Armstrong Number", const ArmstrongView()),
            customButton(context, "Student Details", const StudentView()),
          ],
        ),
      ),
    );
  }
}