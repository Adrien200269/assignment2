import 'package:assignment2/models/even_odd_model.dart';
import 'package:flutter/material.dart';

class EvenOddView extends StatefulWidget {
  const EvenOddView({super.key});

  @override
  State<EvenOddView> createState() => _EvenOddViewState();
}

class _EvenOddViewState extends State<EvenOddView> {
  final numberController = TextEditingController();
  final EvenOddModel evenOddModel = EvenOddModel();

  String result = "";

  void checkEvenOdd() {
    int num = int.parse(numberController.text);

    bool isEven = evenOddModel.isEven(num);

    setState(() {
      result = isEven
          ? "$num is Even"
          : "$num is Odd";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Even Odd Number"),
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
              onPressed: checkEvenOdd,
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