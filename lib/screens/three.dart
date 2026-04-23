import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_logic_master/screens/ui_helper.dart';

class VowelFinder extends ChangeNotifier {
  String _result = "";
  String get result => _result;

  void vowelFind(String input) {
    if (input.trim().isEmpty) {
      _result = "No text Entered";
      notifyListeners();
      return;
    }

    String vowels = "aeiouAEIOU";
    List<String> foundVowels = [];

    for (int i = 0; i < input.length; i++) {
      if (vowels.contains(input[i])) {
        foundVowels.add(input[i]);
      }
    }

    _result = foundVowels.isEmpty ? "No vowels found" : foundVowels.join(', ');
    notifyListeners();
  }
}

class Three extends StatefulWidget {
  const Three({super.key});

  @override
  State<Three> createState() => _ThreeState();
}

class _ThreeState extends State<Three> {
  TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. Added ChangeNotifierProvider here to match Task 2
    return ChangeNotifierProvider(
      create: (context) => VowelFinder(),
      child: Scaffold(
        backgroundColor: UiHelper.primery,
        appBar: AppBar(
          title: const Text(
            "Task 03",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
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
            // 2. Separate Consumer for the button logic
            Consumer<VowelFinder>(
              builder: (context, provider, child) {
                return UiHelper.customButton(
                  text: "Find Vowel",
                  onPressed: () {
                    provider.vowelFind(controller.text);
                    // Optional: controller.clear(); // If you want to clear after click
                  },
                );
              },
            ),
            const SizedBox(height: 20),
            // 3. Separate Consumer for the result display
            Consumer<VowelFinder>(
              builder: (context, provider, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    "Vowels: ${provider.result}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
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
