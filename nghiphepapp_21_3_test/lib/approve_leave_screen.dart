import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LeaveRequest {
  final String id;
  final String reason;
  final bool approved;

  LeaveRequest({required this.id, required this.reason, required this.approved});
}

class ApproveLeaveScreen extends StatefulWidget {
  @override
  _ApproveLeaveScreenState createState() => _ApproveLeaveScreenState();
}

class _ApproveLeaveScreenState extends State<ApproveLeaveScreen> {
  TextEditingController _rejectReasonController = TextEditingController();
  LeaveRequest? _leaveRequest;

  @override
  void initState() {
    super.initState();
    // Load leave request data from API
    _loadLeaveRequest();
  }

  Future<void> _loadLeaveRequest() async {
    try {
      // Replace 'your-api-url' with your actual API endpoint
      final response = await http.get(Uri.parse('https://www.tankchoi.somee.com/api/LeaveRequest/get-leaveRequests'));
      if (response.statusCode == 200) {
        final requestData = jsonDecode(response.body);
        setState(() {
          _leaveRequest = LeaveRequest(
            id: requestData['id'],
            reason: requestData['reason'],
            approved: requestData['approved'],
          );
        });
      } else {
       // throw Exception('Failed to load leave request');
       setState(() {
         _leaveRequest = LeaveRequest(id: "01", reason: "Xin nghi om", approved: false);
       });
      }
    } catch (error) {
      print('Error: $error');
      // Handle error loading leave request
       setState(() {
         _leaveRequest = LeaveRequest(id: "01", reason: "Xin nghi om", approved: false);
       });
    }
  }

  Future<void> _updateLeaveRequest(bool isApproved) async {
    try {
      final Map<String, dynamic> requestData = {
        'id': _leaveRequest!.id,
        'approved': isApproved,
        'rejectReason': _rejectReasonController.text,
      };

      // Replace 'your-api-url' with your actual API endpoint
      final response = await http.put(
        Uri.parse('https://www.tankchoi.somee.com/api/LeaveRequest/get-leaveRequests'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(requestData),
      );

      if (response.statusCode == 200) {
        // Show success message
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Success'),
              content: Text('Leave request updated successfully!'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close the dialog
                    Navigator.pop(context); // Return to main screen
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      } else {
        // Show error message
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Error'),
              content: Text('Failed to update leave request. Please try again later.'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close the dialog
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      }
    } catch (error) {
      print('Error: $error');
      // Handle error updating leave request
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Approve Leave Request'),
      ),
      body: _leaveRequest == null
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Leave Request ID: ${_leaveRequest!.id}'),
                  SizedBox(height: 20),
                  Text('Reason: ${_leaveRequest!.reason}'),
                  SizedBox(height: 20),
                  TextField(
                    controller: _rejectReasonController,
                    decoration: InputDecoration(labelText: 'Reject Reason'),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          _updateLeaveRequest(true); // Approve leave request
                        },
                        child: Text('Approve'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          _updateLeaveRequest(false); // Reject leave request
                        },
                        child: Text('Reject'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
