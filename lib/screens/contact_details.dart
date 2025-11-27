import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:myapp/model/contacts.dart';

class ContactDetails extends StatelessWidget {
  ContactDetails({Key? key, required this.contact}) : super(key: key);

  Contacts contact;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contact Details"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Row(children: [Text("First Name", textAlign: TextAlign.start)]),
            TextField(
              showCursor: false,
              readOnly: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: contact.fname,
              ),
            ),
            Gap(20),
            Row(children: [Text("Last Name", textAlign: TextAlign.start)]),

            TextField(
             
              readOnly: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: contact.lname,
              ),
            ),
            Gap(20),
            Row(children: [Text("Phone Number", textAlign: TextAlign.start)]),

            TextField(
              readOnly: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "${contact.pnum}",
              ),
            ),
            Gap(20),
            Row(children: [Text("Address", textAlign: TextAlign.start)]),

            TextField(
              readOnly: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: contact.address,
              ),
            ),
            Gap(20),
            Row(children: [Text("Email", textAlign: TextAlign.start)]),

            TextField(
              readOnly: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: contact.email,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
