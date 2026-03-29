import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PieChartExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pie Chart Example")),
      body: Center(
        child: SizedBox(
          height: 400,
          width: 400,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 0,
              sections: [
                PieChartSectionData(
                  value: 70,
                  color: Colors.blue,
                  title: '70%',
                  radius: 80,
                ),
                PieChartSectionData(
                  value: 30,
                  color: Colors.red,
                  title: '30%',
                  radius: 80,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}