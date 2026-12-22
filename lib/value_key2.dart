import 'package:flutter/material.dart';
import 'package:flutter_application_2/value_key3.dart';

class ValueKeyExample2 extends StatefulWidget {
  ValueKeyExample2({super.key});

  @override
  State<ValueKeyExample2> createState() => _ValueKeyExample2State();
}

class _ValueKeyExample2State extends State<ValueKeyExample2> {
  bool _showEmail = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ValueKey 2'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_forward),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ValueKeyExample3()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_showEmail)
              TextField(
                key: ValueKey(MyObject('email')),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  icon: Icon(Icons.email),
                  labelText: 'E-mail',
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            TextField(
              key: ValueKey(MyObject('username')),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                icon: Icon(Icons.people),
                labelText: 'Username',
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          shape: StadiumBorder(),
          backgroundColor: Color(0xFF23346B),
          textStyle: TextStyle(fontSize: 20),
        ),
        icon: Icon(Icons.visibility_off),
        label: Text('Delete email'),
        onPressed: () => setState(() => _showEmail = false),
      ),
    );
  }
}

class MyObject {
  final String keyString;

  MyObject(this.keyString);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MyObject &&
          runtimeType == other.runtimeType &&
          keyString == other.keyString;

  @override
  int get hashCode => keyString.hashCode;
}
