import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardPage extends StatelessWidget {
  final int managerCount;
  final int adminCount;

  const DashboardPage({
    super.key,
    required this.managerCount,
    required this.adminCount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              /// 🔹 Header
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Dashboard",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          child: Icon(Icons.person),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Halo, Hani"),
                            Text("Selamat siang!",
                                style: TextStyle(fontSize: 12)),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),

              SizedBox(height: 20),

              /// 🔹 Card
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text("Attendance",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),

                    SizedBox(height: 20),

                    /// 🔹 Chart
                    SizedBox(
                      height: 200,
                      child: PieChart(

                        PieChartData(
                          centerSpaceRadius: 0,
                          sections: [
                            PieChartSectionData(
                              value: managerCount.toDouble(),
                              color: Colors.red,
                              title: "$managerCount.%",
                              titleStyle: TextStyle(fontSize: 14,fontWeight:FontWeight.bold,color: Colors.white ),
                              radius: 80,
                            ),
                            PieChartSectionData(
                              value: adminCount.toDouble(),
                              color: Colors.blue,
                              titleStyle: TextStyle(fontSize: 14,fontWeight:FontWeight.bold,color: Colors.white ),

                              title: "$adminCount.%",
                              radius: 80,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Spacer(),

              Text("© Perusahaan2024")
            ],
          ),
        ),
      ),
    );
  }
}