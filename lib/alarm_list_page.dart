import 'package:flutter/material.dart';
import 'package:flutter_application_1/edit_alarm_page.dart';

class AlarmListPage extends StatefulWidget {
  const AlarmListPage({super.key});

  @override
  State<AlarmListPage> createState() => _AlarmListPageState();
}

class _AlarmListPageState extends State<AlarmListPage> {
  bool isOn1 = false;
  bool isOn2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Alarm List"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: ListView.builder(
          itemCount: 4,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditAlarmPage()),
                  );
                },
                child: ListTile(
                  title: Text("02.50"),
                  subtitle: Text("Everyday"),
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
            );
          },
        ),
      ),
    );
  }
}
