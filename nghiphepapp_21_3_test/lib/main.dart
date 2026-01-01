import 'package:flutter/material.dart';
import 'approve_leave_screen.dart';
import 'update_profile_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leave Management',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Leave Management'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'Account Setting') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UpdateProfileScreen()),
                );
              } else if (value == 'Approve Leave') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ApproveLeaveScreen()),
                );
              }
            },
            itemBuilder: (BuildContext context) {
              return ['Account Setting', 'Approve Leave'].map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Center(
        child: Text('Welcome to Leave Management App'),
      ),
    );
  }
}
