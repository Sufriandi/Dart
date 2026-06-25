import 'package:flutter/material.dart';
void main() {
runApp(const MyApp());
}
class MyApp extends StatelessWidget {
const MyApp({Key? key}) : super(key: key);
// This widget is the root of your application.
@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Flutter Demo',
theme: ThemeData(
primarySwatch: Colors.blue,
),
home: const FirstScreen(title: 'Flutter Demo Home Page'),
);
}
}

class FirstScreen extends StatelessWidget {
const FirstScreen({Key? key, required this.title}) : super(key: key);
final String title;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('First Screen'),
),
body: Center(
child: ElevatedButton(
child: const Text('Buka Screen 2'),
onPressed: () {
Navigator.push(context,
MaterialPageRoute(builder: (BuildContext context) {
return const SecondScreen();
}));
},
),
),
);
}
}
class SecondScreen extends StatelessWidget {
const SecondScreen({Key? key}) : super(key: key);
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Second Screen'),
),
body: Center(

child: ElevatedButton(
child: const Text('Kembali ke Screen 1'),
onPressed: () {},
),
),
);
}
}