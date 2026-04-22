import 'package:assignment2/models/palindrome_model.dart';
import 'package:flutter/material.dart';

class PalindromeView extends StatefulWidget {
  const PalindromeView({super.key});

  @override
  State<PalindromeView> createState() => _PalindromeViewState();
}

class _PalindromeViewState extends State<PalindromeView> {
  final numberController = TextEditingController();
  final PalindromeModel palindromeModel = PalindromeModel();

  String result = "";

  void checkPalindrome() {
    String input = numberController.text;

    bool isPalindrome = palindromeModel.isPalindrome(input);

    setState(() {
      result = isPalindrome
          ? "$input is Palindrome"
          : "$input is Not Palindrome";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Palindrome Number"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: numberController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Number",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: checkPalindrome,
              child: const Text("Check"),
            ),
            const SizedBox(height: 10),
            Text(
              result,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}