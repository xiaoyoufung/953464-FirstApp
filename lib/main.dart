import 'package:firstapp/pages/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Computer's Today",
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const HomePage(),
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
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              "Calculate",
              style: TextStyle(
                fontFamily: "Sueakrong",
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
                backgroundColor: Colors.pink,
                fontSize: 20
              ),
            ),
            SizedBox(height: 20),
            Image.asset('assets/food.jpg', height: 200,),
            SizedBox(height: 20),
            priceTextField(),
            amountTextField(),
            calculateButton(),
            showTotalText(),
            receiveMoneyTextField(),
            changeCalculateButton(),
            showChangeText(),
          ],
        ),
      ),
    );
  }

  Widget priceTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "price per item",
        ),
        keyboardType: TextInputType.number,
        controller: price,
      ),
    );
  }

  Widget amountTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "amount of items",
        ),
        keyboardType: TextInputType.number,
        controller: amount,
      ),
    );
  }

  Widget calculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (price.text.isNotEmpty && amount.text.isNotEmpty) {
            setState(() {
              _total = double.parse(price.text) * double.parse(amount.text);
            });
          }
        },
        child: Text('Calculate Total'),
      ),
    );
  }

  Widget showTotalText() {
    return Text('Total : $_total Baht');
  }

  Widget receiveMoneyTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "get money",
        ),
        keyboardType: TextInputType.number,
        controller: change,
      ),
    );
  }

  Widget changeCalculateButton() {
    return ElevatedButton(
      onPressed: () {
        if (change.text.isNotEmpty &&
            amount.text.isNotEmpty &&
            price.text.isNotEmpty) {
          if (double.parse(change.text) < _total) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('money is not enough')));
          } else {
            setState(() {
              _change = double.parse(change.text) - _total;
            });
          }
        }
      },
      child: Text('Calculate Change'),
    );
  }

  Widget showChangeText() {
    return Text('Change: $_change Baht');
  }
}
