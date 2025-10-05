import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 6,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Tugas Modul 1_Fauzi Amrul Azmi_STI202303559'),
            bottom: const TabBar(
              tabs: [
                Tab(text: "HELLO WORLD!"),
                Tab(text: "Widget Column"),
                Tab(text: "Widget Row"),
                Tab(text: "StatelessWidget"),
                Tab(text: "StatefulWidget"),
                Tab(text: "form"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              const Center(child: Text('Hello, World!',textDirection: TextDirection.ltr,)),

              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      color: Colors.orange,
                      child: const FlutterLogo(size: 60.0),
                    ),
                    Container(
                      color: Colors.blue,
                      child: FlutterLogo(size: 60.0),
                    ),
                    Container(
                      color: Colors.purple,
                      child: FlutterLogo(size: 60.0),
                    ),
                  ],
                ),
              ),

              
              Center(child: Row(
                children: [
                  Container(
                    color: Colors.orange,
                    child: FlutterLogo(size: 60.0),
                  ),
                  Container(
                    color: Colors.blue,
                    child: FlutterLogo(size: 60.0),
                  ),
                  Container(
                    color: Colors.purple,
                    child: FlutterLogo(size: 60.0),
                  ),
                ],
              )),
               // 4. Konten untuk tab "Stateless & Stateful"
              // Di sini kita masukkan widget dari tugas Anda.
              StatelessExamplePage(),
              ExampleApp(),
        

              // 5. Konten untuk tab "Form" (placeholder)
              Center(child: Text('Ini adalah Halaman untuk Form')),
            ],
          ),
        ),  
      ),
    );
  }
}

class   StatelessExamplePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contoh'),
      ),
      body: Center(
        child: Text(
          '10',
          style: TextStyle(fontSize: 30),
        ),
      )
    );
  }
}

  class ExampleApp extends StatefulWidget { 
    @override
    State<StatefulWidget> createState() {
      return _ExampleAppState();
    }
  }

  class _ExampleAppState extends State<ExampleApp> {
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text('ExampleApp')),
        body: Container(
          child: Center(
            child: NumberScreen(),
          ),
        )
      );
    }
  }
  
  class   NumberScreen extends StatefulWidget {
    @override
    State<StatefulWidget> createState() {
      return _NumberScreenState();
    }
  }

  class _NumberScreenState extends State<NumberScreen> {
    int _currentNumber = 0;

    void _incrementNumber() {
      setState(() {
        _currentNumber++;
      });
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text('NumberScreen')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Current Number: $_currentNumber'),
              ElevatedButton(
                onPressed: _incrementNumber,
                child: Text('Increment'),
              ),
            ],
          ),
        ),
      );
    }
  }
