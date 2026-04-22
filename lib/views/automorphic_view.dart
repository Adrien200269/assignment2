import 'package:assignment2/models/automorphic_model.dart';
import 'package:flutter/material.dart';

class AutomorphicView extends StatefulWidget {
  const AutomorphicView({super.key});

  @override
  State<AutomorphicView> createState() => _AutomorphicViewState();
}

class _AutomorphicViewState extends State<AutomorphicView> {
  final numberController = TextEditingController();
  final AutomorphicModel automorphicModel = AutomorphicModel();

  String result = "";

  void checkAutomorphic() {
    int num = int.parse(numberController.text);

    bool isAutomorphic = automorphicModel.isAutomorphic(num);

    setState(() {
      result = isAutomorphic
          ? "$num is Automorphic"
          : "$num is Not Automorphic";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Automorphic Number"),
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
              onPressed: checkAutomorphic,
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