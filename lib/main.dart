import 'package:flutter/material.dart';
import 'widgets/counters_widget.dart';
import 'widgets/student_input_widget.dart';
import 'widgets/student_card_widget.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AttendancePage(),
  ));
}

class AttendancePage extends StatefulWidget {
  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  List<String> studentNames = [];
  List<bool> isPresentList = [];
  TextEditingController nameController = TextEditingController();

  void addStudent() {
    if (nameController.text != "") {
      setState(() {
        studentNames.add(nameController.text);
        isPresentList.add(true);
        nameController.clear();
      });
    }
  }

  int getPresentCount() {
    int count = 0;
    for (int i = 0; i < isPresentList.length; i++) {
      if (isPresentList[i] == true) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    int presentCount = getPresentCount();
    int absentCount = studentNames.length - presentCount;

    return Scaffold(
      appBar: AppBar(
        title: Text("Attendance Tracker"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            CountersWidget(
              present: presentCount,
              absent: absentCount,
            ),
            SizedBox(height: 20),
            StudentInputWidget(
              controller: nameController,
              onAdd: addStudent,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: studentNames.length,
                itemBuilder: (context, index) {
                  return StudentCardWidget(
                    studentName: studentNames[index],
                    isPresent: isPresentList[index],
                    onChanged: (value) {
                      setState(() {
                        isPresentList[index] = value;
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
