import 'package:flutter/material.dart';

class ValueKeyExample3 extends StatefulWidget {
  ValueKeyExample3({super.key});

  @override
  ValueKeyExample3State createState() => ValueKeyExample3State();
}

class ValueKeyExample3State extends State<ValueKeyExample3> {
  final List<String> _elements = List.generate(
    100,
    (index) => 'Element $index',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ValueKey 3'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: ReorderableListView.builder(
        itemCount: _elements.length,

        itemBuilder: (context, index) {
          return Card(
            key: ValueKey(_elements[index]),
            color: Color(0xFF7B9CF4),
            elevation: 2,
            margin: EdgeInsets.all(10),
            child: ListTile(
              contentPadding: EdgeInsets.all(25),
              title: Text(
                _elements[index],
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              trailing: Icon(Icons.drag_handle, color: Colors.black),
              subtitle: TextField(
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter text',
                  hintStyle: TextStyle(color: Colors.black),
                ),
              ),
            ),
          );
        },

        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (newIndex > oldIndex) {
              newIndex--;
            }

            final element = _elements.removeAt(oldIndex);
            _elements.insert(newIndex, element);
          });
        },
      ),
    );
  }
}
