import 'package:attendence_management_system/pages/bottomNavBar.dart';
import 'package:attendence_management_system/model/userDetailModel.dart';
import 'package:attendence_management_system/theme/colors.dart';
import 'package:flutter/material.dart';

class AttendanceSheetPage extends StatelessWidget {
  final List<Student> students;
  final List<int> attendanceStatus;

  const AttendanceSheetPage({
    Key? key,
    required this.students,
    required this.attendanceStatus,
  }) : super(key: key);

  String _getStatusText(int status) {
    switch (status) {
      case 1:
        return 'Present';
      case 0:
        return 'Absent';
      case 2:
        return 'Leave';
      default:
        return 'Unknown';
    }
  }

  Color _getStatusColor(int status) {
    switch (status) {
      case 1:
        return green;
      case 0:
        return red;
      case 2:
        return yellow;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance Sheet'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Attendance Sheet',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: students.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final student = students[index];
                  final status = attendanceStatus[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),
                    title: Text(student.studentName),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _getStatusColor(status),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _getStatusText(status),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginNavScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: const Size(double.maxFinite, 48),
              ),
              child: const Text('Finish'),
            ),
          ],
        ),
      ),
    );
  }
}