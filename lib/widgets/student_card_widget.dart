import 'package:flutter/material.dart';

class StudentCardWidget extends StatelessWidget {
  final String studentName;
  final bool isPresent;
  final ValueChanged<bool> onChanged;

  const StudentCardWidget({
    Key? key,
    required this.studentName,
    required this.isPresent,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(studentName),
        subtitle: Text(
          isPresent ? "Present" : "Absent",
          style: TextStyle(
            color: isPresent ? Colors.green : Colors.red,
          ),
        ),
        trailing: Switch(
          value: isPresent,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
