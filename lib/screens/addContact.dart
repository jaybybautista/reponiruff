import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:myapp/data/contactList.dart';
import 'package:myapp/model/contacts.dart';

class AddContact extends StatefulWidget {
  AddContact({Key? key}) : super(key: key);

  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {
  @override
  Widget build(BuildContext context) {
    var fname = TextEditingController();
    var lname = TextEditingController();
    var phone = TextEditingController();
    var email = TextEditingController();
    var address = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text("Add New Contact")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: fname,
              decoration: InputDecoration(
                labelText: 'First Name',
                border: OutlineInputBorder(),
              ),
            ),
            Gap(15),
            TextField(
              controller: lname,
              decoration: InputDecoration(
                labelText: 'Last Name',
                border: OutlineInputBorder(),
              ),
            ),
            Gap(15),
            TextField(
              keyboardType: TextInputType.phone,
              controller: phone,
              decoration: InputDecoration(
                labelText: 'Contact #',
                border: OutlineInputBorder(),
              ),
            ),
            Gap(15),
            TextField(
              controller: address,
              decoration: InputDecoration(
                labelText: 'Address',
                border: OutlineInputBorder(),
              ),
            ),
            Gap(15),
            TextField(
              controller: email,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        ContactList.add(
                          Contacts(
                            lname: lname.text,
                            fname: fname.text,
                            pnum: int.parse(phone.text),
                            address: address.text,
                            email: email.text,
                          ),
                        );
                      });
                    },
                    child: Text("Add Contact"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
