import 'package:flutter/material.dart';
import 'package:flutter_application_1/alarm_page.dart';
import 'package:flutter_application_1/stopwatch_page.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      // initialRoute: '/',
      // routes: {
      //   '/': (context) => MyHomePage(title: "AlarmAPP"),
      //   '/alarm': (context) => AlarmPage()
      // },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(
          "AlarmAPP",
          style: GoogleFonts.macondo(fontWeight: FontWeight.bold),
        ),
        leading: Icon(Icons.circle_notifications),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Image.asset("assets/img/alarm-clock.png"),
          Padding(
            padding: EdgeInsetsGeometry.only(top: 30),
            child: Text(
              "Alarm Asoy Geboy",
              style: GoogleFonts.birthstone(
                fontSize: 70,
                color: Colors.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(right: 5.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AlarmPage()),
                    );
                  },
                  child: Text(
                    "Alarm",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(left: 5.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StopwatchPage()),
                    );
                  },
                  child: Text(
                    "Stopwatch",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
