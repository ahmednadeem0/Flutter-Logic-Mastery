import 'package:flutter/material.dart';
import 'package:flutter_logic_master/screens/ui_helper.dart';

class One extends StatefulWidget {
  const One({super.key});

  @override
  State<One> createState() => _OneState();
}

class _OneState extends State<One> {
  TextEditingController controller = TextEditingController();
  String result = "";
  void reverseText() {
    String input = controller.text;
    result = "";
    for (int i = input.length - 1; i >= 0; i--) {
      result = result + input[i];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0e101f),
      appBar: AppBar(
        title: Text(
          "Task 01",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        elevation: 0,
        centerTitle: true,
        backgroundColor: Color(0xff0e101f),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            UiHelper.customTextField(
              controller: controller,
              hint: "Enter Text",
            ),
            SizedBox(height: 30),
            UiHelper.customButton(
              text: "Reversed",
              onPressed: () {
                reverseText();

                setState(() {
                  controller.clear();
                });
              },
            ),
            SizedBox(height: 30),
            Text(
              "Result: $result",
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
