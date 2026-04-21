import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_logic_master/screens/ui_helper.dart';

class TextReverseProvider extends ChangeNotifier {
  String _result = "";

  String get result => _result;

  void reverseText(String input) {
    _result = input.split('').reversed.join('');
    notifyListeners();
  }
}

class One extends StatefulWidget {
  const One({super.key});

  @override
  State<One> createState() => _OneState();
}

class _OneState extends State<One> {
  TextEditingController controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TextReverseProvider(),
      child: Scaffold(
        backgroundColor: Color(0xff0e101f),
        appBar: AppBar(
          title: Text(
            "Task 01",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          iconTheme: IconThemeData(color: Colors.white),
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
              Consumer<TextReverseProvider>(
                builder: (context, provider, child) {
                  return UiHelper.customButton(
                    text: "Reversed",
                    onPressed: () {
                      provider.reverseText(controller.text);
                      controller.clear();
                    },
                  );
                },
              ),
              SizedBox(height: 30),
              Consumer<TextReverseProvider>(
                builder: (context, provider, child) {
                  return Text(
                    "Result: ${provider.result}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
