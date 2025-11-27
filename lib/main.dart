import 'package:flutter/material.dart';
import 'package:myapp/screens/mainScreen.dart';

void main() {
  runApp(Contacts());
}

class Contacts extends StatefulWidget {
  Contacts({Key? key}) : super(key: key);

  @override
  _ContactsState createState() => _ContactsState();
}

class _ContactsState extends State<Contacts> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Mainscreen());
  }
}
