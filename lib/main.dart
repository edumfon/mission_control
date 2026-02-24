import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // set counter value
  int _counter = 0;

  // ignore: non_constant_identifier_names
  Color _counterColor() {
    if (_counter == 0) return Colors.red;
    if (_counter >= 1 && _counter <= 50) return Colors.yellow;
    return Colors.green;
  }

  String _counterStatus(){
    if (_counter == 100) {
      return 'Liftoff!';
    }
    return '';
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
Container(
  color: _counterColor(),
  child: Image.asset('assets/mc.png', width: 200, height: 200, fit: BoxFit.contain),
),
Text(
  _counter == 100 ? 'LIFTOFF!' : '$_counter',
  style: const TextStyle(fontSize: 50),
),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                 if (_counter < 100) _counter++;

                });
              },
              child: const Text('Ignite'), //when the button is pressed, the counter should increment by 1
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_counter > 0) _counter--;

                });
              },
              child: const Text('Decrement'), //Safety controls (abort and reset)
            ),
          ),
      Padding (
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              _counter = 0;
            });
          },
          child: const Text('Reset'),
        ),
      ),
          Text(_counterStatus(), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt().clamp(0, 100);
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
        ],
      ),
    );
  }
}