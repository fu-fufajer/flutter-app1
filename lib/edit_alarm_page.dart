import 'package:flutter/material.dart';

class EditAlarmPage extends StatefulWidget {
  const EditAlarmPage({super.key});

  @override
  State<EditAlarmPage> createState() => _EditAlarmPageState();
}

class _EditAlarmPageState extends State<EditAlarmPage> {
  bool isOn1 = false;
  bool isOn2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Alarm"),
        backgroundColor: Colors.amber,
        actions: [Icon(Icons.check)],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          spacing: 30,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.all(30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 70,
                children: [
                  Column(
                    children: [
                      Text(
                        "02",
                        style: TextStyle(fontSize: 40, color: Colors.grey[400]),
                      ),
                      Text("03", style: TextStyle(fontSize: 40)),
                      Text(
                        "04",
                        style: TextStyle(fontSize: 40, color: Colors.grey[400]),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "14",
                        style: TextStyle(fontSize: 40, color: Colors.grey[400]),
                      ),
                      Text("15", style: TextStyle(fontSize: 40)),
                      Text(
                        "16",
                        style: TextStyle(fontSize: 40, color: Colors.grey[400]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              spacing: 10,
              children: [
                Card(
                  child: ListTile(
                    title: Text("Repeat"),
                    trailing: Text(
                      "Every Day >",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text("Skip National Holidays"),
                    trailing: Switch(
                      value: isOn1,
                      onChanged: (value) {
                        setState(() {
                          isOn1 = value;
                        });
                      },
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text("Alarm Song"),
                    trailing: Text(
                      "After The Rain",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text("Label"),
                    trailing: Text(
                      ">",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text("Snooze"),
                    trailing: Text(
                      "10 Minute >",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text("Vibrating when Ringing"),
                    trailing: Switch(
                      value: isOn2,
                      onChanged: (value) {
                        setState(() {
                          isOn2 = value;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
