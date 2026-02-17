import 'package:flutter/material.dart';
import '../models/user_role.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  UserRole role = UserRole.student;
  late AnimationController controller;

  @override
  void initState() {
    controller = AnimationController(
        vsync: this, duration: Duration(milliseconds: 800))
      ..forward();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: controller,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shield, size: 80, color: Colors.red),
              SizedBox(height: 30),
              DropdownButton<UserRole>(
                value: role,
                items: UserRole.values
                    .map((r) => DropdownMenuItem(
                          value: r,
                          child: Text(r.name.toUpperCase()),
                        ))
                    .toList(),
                onChanged: (r) => setState(() => role = r!),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                child: Text('ENTER'),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => HomeScreen(role: role)),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}