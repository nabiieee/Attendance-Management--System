import 'package:attendence_management_system/pages/bottomNavBar.dart';
import 'package:flutter/material.dart';

class PresentStudentsPage extends StatelessWidget {
  final List<String> presentStudents;

  const PresentStudentsPage({Key? key, required this.presentStudents})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool hasPresent = presentStudents.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Present Students'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Present Students',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (!hasPresent)
              const Text(
                'No students were marked present. Please go back and select present students.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            if (hasPresent)
              Expanded(
                child: ListView.separated(
                  itemCount: presentStudents.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text('${index + 1}'),
                      ),
                      title: Text(presentStudents[index]),
                    );
                  },
                ),
              ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (hasPresent) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                        builder: (context) => const LoginNavScreen()),
                    (route) => false,
                  );
                } else {
                  Navigator.of(context).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                  fixedSize: const Size(double.maxFinite, 48)),
              child: Text(hasPresent ? 'Finish' : 'Back to attendance'),
            ),
          ],
        ),
      ),
    );
  }
}
