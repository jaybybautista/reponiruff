import 'package:flutter/material.dart';
import 'package:myapp/screens/addContact.dart';
import 'package:myapp/screens/conslist.dart';

class Mainscreen extends StatefulWidget {
  Mainscreen({Key? key}) : super(key: key);

  @override
  _MainscreenState createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("Contacts Organizers"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => AddContact()));
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Conslist(),
    );
  }
}
