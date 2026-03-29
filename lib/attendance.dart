import 'package:flutter/material.dart';

class AttendanceGrid extends StatelessWidget {
  final int daysInMonth = 30; // مثلا 30 يوم
  final Map<int, String> dayStatus = {
    1: "present",
    2: "absent",
    3: "late",
    4: "holiday",
    // … باقي الأيام
  };

  Color getColor(String status) {
    switch (status) {
      case "present":
        return Colors.green;
      case "absent":
        return Colors.red;
      case "late":
        return Colors.orange;
      case "holiday":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7, // 7 أيام في الأسبوع
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 1,
      ),
      itemCount: daysInMonth,
      itemBuilder: (context, index) {
        int day = index + 1;
        String status = dayStatus[day] ?? "none";
        return Container(
          decoration: BoxDecoration(
            color: getColor(status),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$day', style: TextStyle(color: Colors.white)),
                Text(status, style: TextStyle(fontSize: 10, color: Colors.white)),
              ],
            ),
          ),
        );
      },
    );
  }
}