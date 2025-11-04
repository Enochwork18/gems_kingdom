import 'package:flutter/material.dart';

class LogoutScreen extends StatefulWidget {
  const LogoutScreen({Key? key}) : super(key: key);

  @override
  _LogoutScreenState createState() => _LogoutScreenState();
}

class _LogoutScreenState extends State<LogoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green.shade100,
      alignment: Alignment.center,
      child: const Text(
        'Log Out',
        style: TextStyle(fontSize: 40),
      ),
    );
  }
}