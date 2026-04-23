import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_logic_master/screens/one.dart';
import 'package:flutter_logic_master/screens/three.dart';
import 'package:flutter_logic_master/screens/task_model.dart';
import 'package:flutter_logic_master/screens/two.dart';
import 'package:flutter_logic_master/screens/ui_helper.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final List<TaskModel> tasks = [
    TaskModel(
      title: "Reverse Text Logic",
      subtitle: " Input 'Hello' -> Output 'olleH'. Use split, reversed, join.",
      screen: One(),
    ),
    TaskModel(
      title: " Character Counter",
      subtitle: "Real-time update 'Count: 12' as user types in TextField",

      screen: Two(),
    ),

    TaskModel(
      title: "Vowel Finder",
      subtitle:
          "Button click par bataye ke text mein kitne vowels (a,e,i,o,u) hain.",
      screen: Three(),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UiHelper.primery,
      appBar: AppBar(
        title: Text(
          "Flutter Logic Mastery",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 15, left: 20, right: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                      width: 1.5,
                    ),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.withValues(alpha: 0.5),
                      child: Text(
                        "${index + 1}",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      tasks[index].title,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      tasks[index].subtitle,
                      style: TextStyle(color: Colors.white70),
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 16,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => tasks[index].screen,
                          ),
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => tasks[index].screen,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
