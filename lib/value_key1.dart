import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_2/value_key2.dart';

class ValueKeyExample1 extends StatefulWidget {
  ValueKeyExample1({super.key});

  @override
  ValueKeyExample1State createState() => ValueKeyExample1State();
}

class ValueKeyExample1State extends State<ValueKeyExample1> {
  int counter = 0;

  @override
  void initState() {
    super.initState();
    log('# ValueKeyExample1 init state');
  }

  @override
  Widget build(BuildContext context) {
    log('ValueKeyExample1 - call method build(context)');
    return Scaffold(
      appBar: AppBar(
        title: Text('ValueKey 1'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_forward),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ValueKeyExample2()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ScaleAnimated(
              duration: Duration(seconds: 2),
              child: Text(
                "Widget without a key: $counter",
                style: TextStyle(fontSize: 30),
              ),
            ),
            ScaleAnimated(
              key: ValueKey(counter),
              duration: Duration(seconds: 2),
              child: Text(
                "Widget with a key: $counter",
                style: TextStyle(fontSize: 30),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
              },
              style: ElevatedButton.styleFrom(
                shape: StadiumBorder(),
                backgroundColor: Color(0xFF7B9CF4),
                textStyle: TextStyle(fontSize: 20),
              ),
              child: Text("Click me"),
            ),
          ],
        ),
      ),
    );
  }
}

class ScaleAnimated extends StatefulWidget {
  final Widget child;
  final Duration duration;

  ScaleAnimated({super.key, required this.duration, required this.child});

  @override
  State<ScaleAnimated> createState() => ScaleAnimatedState();
}

class ScaleAnimatedState extends State<ScaleAnimated>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    log('# ScaleAnimated init state');
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      upperBound: 1.0,
      lowerBound: 0.0,
    );
    _controller.forward();
    _animation = CurvedAnimation(parent: _controller, curve: Curves.linear);
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _animation, child: widget.child);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
