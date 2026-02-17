import 'package:flutter/material.dart';
import 'home_screen.dart';


class LoginScreen  extends StatefulWidget{


  @override
  State<LoginScreen> createState() => _LoginScreenState();

}

class _LoginScreenState extends State<LoginScreen>
  with SingleTickerProviderStateMixin {
    late AnimationController _controller;
    late Animation<double> _fade;

    @override
    void initState()
    {
      super.initState();
      _controller =AnimationController(vsync: this, duration: Duration(milliseconds: 800));
      _fade = Tween<double>(begin: 0, end: 1).animate(_controller);
      _controller.forward();
    }
      @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fade,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shield, size: 80, color: Colors.red),
                SizedBox(height: 20),
                Text(
                  'Campus Safety',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  child: Text('Sign In'),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        transitionDuration: Duration(milliseconds: 600),
                        pageBuilder: (_, __, ___) => HomeScreen(),
                        transitionsBuilder: (_, anim, __, child) =>
                            SlideTransition(
                          position: Tween(
                            begin: Offset(0, 1),
                            end: Offset.zero,
                          ).animate(anim),
                          child: child,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}