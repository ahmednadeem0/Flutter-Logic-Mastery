import 'package:flutter/material.dart';

class TaskModel {
  final String title;
  final String subtitle;
  final Widget screen;

  TaskModel({
    required this.title,
    required this.subtitle,
    required this.screen,
  });
}
