import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PanicScreen extends StatefulWidget {
  @override
  State<PanicScreen> createState() => _PanicScreenState();
}

class _PanicScreenState extends State<PanicScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse =
        AnimationController(vsync: this, duration: Duration(seconds: 1))
          ..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Emergency')),
      body: Center(
        child: ScaleTransition(
          scale: Tween(begin: 1.0, end: 1.2).animate(_pulse),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              padding: EdgeInsets.all(60),
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              Fluttertoast.showToast(msg: 'SOS Sent to Security');
            },
            child: Text(
              'SOS',
              style: TextStyle(fontSize: 28, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}