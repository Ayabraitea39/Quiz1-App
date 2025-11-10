import 'package:aya_braitea/MainApp.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Mainapp());
}

@override
Widget build(BuildContext context) {
  return const MaterialApp(
    home: Scaffold(body: Center(child: Text('Hello World!'))),
  );
}
