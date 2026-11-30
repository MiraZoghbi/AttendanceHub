import 'package:flutter/material.dart';

class CountersWidget extends StatelessWidget {
  final int present;
  final int absent;

  const CountersWidget({
    Key? key,
    required this.present,
    required this.absent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          padding: EdgeInsets.all(15),
          color: Colors.green,
          child: Text(
            "Present: $present",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
        Container(
          padding: EdgeInsets.all(15),
          color: Colors.red,
          child: Text(
            "Absent: $absent",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ],
    );
  }
}
