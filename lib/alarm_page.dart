import 'package:flutter/material.dart';
import 'package:flutter_application_1/alarm_list_page.dart';

class AlarmPage extends StatefulWidget {
  const AlarmPage({super.key});

  @override
  State<AlarmPage> createState() => _AlarmPageState();
}

class _AlarmPageState extends State<AlarmPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("Set Your Alarm"),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: 30),
            child: Center(
              child: Icon(Icons.alarm, size: 100, color: Colors.deepOrange),
            ),
          ),
          Text("06 : 07", style: TextStyle(fontSize: 20)),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Set My Alarm"),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey[200],
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AlarmListPage()),
          );
        },
        child: Icon(Icons.add, size: 30),
      ),
    );
  }
}
