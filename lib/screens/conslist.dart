import 'package:flutter/material.dart';
import 'package:myapp/data/contactList.dart';
import 'package:myapp/screens/contact_details.dart';

class Conslist extends StatefulWidget {
  Conslist({Key? key}) : super(key: key);

  @override
  _ConslistState createState() => _ConslistState();
}

class _ConslistState extends State<Conslist> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (_, index) {
        final contact = ContactList[index];
        return Card(
          child: ListTile(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ContactDetails(contact: contact),
              ),
            ),
            leading: CircleAvatar(
              child: Text("${contact.fname[0]}${contact.lname[0]}"),
            ),
            title: Text("${contact.fname} ${contact.lname}"),
            subtitle: Text("${contact.pnum}"),
            trailing: IconButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Confrim Deletion"),
                    content: Text(
                      "Are you sure you want to delete ${contact.fname} ${contact.lname} as a contact?",
                    ),
                    actions: [
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            ContactList.removeAt(index);
                            Navigator.of(context).pop();
                          });
                        },
                        child: Text("Yes"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text("No"),
                      ),
                    ],
                  ),
                );
              },
              icon: Icon(Icons.delete),
            ),
          ),
        );
      },
      itemCount: ContactList.length,
    );
  }
}
