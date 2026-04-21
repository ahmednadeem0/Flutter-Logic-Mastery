import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_logic_master/screens/ui_helper.dart';

class CountTextChars extends ChangeNotifier {
  String _result = "";
  String get result => _result;
  void countText(String input) {
    final onlyLetters = input.replaceAll(RegExp(r'[^a-zA-Z]'), '');
    _result = onlyLetters.length.toString();
    notifyListeners();
  }
}

class Two extends StatefulWidget {
  const Two({super.key});

  @override
  State<Two> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<Two> {
  TextEditingController controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CountTextChars(),
      child: Scaffold(
        backgroundColor: UiHelper.primery,
        appBar: AppBar(
          title: Text(
            "Task 02",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          iconTheme: IconThemeData(color: Colors.white),
          elevation: 0,
          centerTitle: true,
          backgroundColor: UiHelper.primery,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: UiHelper.customTextField(
                controller: controller,
                hint: "Enter Text",
              ),
            ),
            Consumer<CountTextChars>(
              builder: (context, provider, child) {
                return UiHelper.customButton(
                  text: "Count",
                  onPressed: () {
                    provider.countText(controller.text);
                    controller.clear();
                  },
                );
              },
            ),
            Consumer<CountTextChars>(
              builder: (context, provider, child) {
                return Text(
                  "User Entered Characters: ${provider.result}",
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
    );
  }
}
