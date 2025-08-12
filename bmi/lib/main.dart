import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtcontroller = TextEditingController();
  var ftcontroller = TextEditingController();
  var incontroller = TextEditingController();
  var result = "";
  var bgColor = Colors.indigo.shade200;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true, // Centers the title
          backgroundColor: Colors.teal, // Nice modern color
          elevation: 6, // Adds shadow
          shadowColor: Colors.tealAccent, // Soft shadow color
          title: const Text(
            'BMI CALCULATOR',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              letterSpacing: 2, // Space between letters for style
              color: Colors.white, // Clean white text
            ),
          ),
        ),
        body: Container(
          color: bgColor,
          child: Center(
            child: Container(
              width: 300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'BMI',
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
                  ),

                  SizedBox(height: 21),
                  TextField(
                    controller: wtcontroller,
                    decoration: InputDecoration(
                      labelText: "Enter your weight in Kgs",
                      prefixIcon: Icon(Icons.line_weight),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 11),
                  TextField(
                    controller: ftcontroller,
                    decoration: InputDecoration(
                      labelText: "Enter your height in feet",
                      prefixIcon: Icon(Icons.height),
                    ),
                    keyboardType: TextInputType.number,
                  ),

                  SizedBox(height: 11),
                  TextField(
                    controller: incontroller,
                    decoration: InputDecoration(
                      labelText: "Enter your height in inches",
                      prefixIcon: Icon(Icons.height),
                    ),
                    keyboardType: TextInputType.number,
                  ),

                  SizedBox(height: 11),
                  ElevatedButton(
                    onPressed: () {
                      var wt = wtcontroller.text.toString();
                      var ft = ftcontroller.text.toString();
                      var inch = incontroller.text.toString();

                      if (wt != "" && ft != "" && inch != "") {
                        var iWt = int.parse(wt);
                        var iFt = int.parse(ft);
                        var iInch = int.parse(inch);

                        var tInch = (iFt * 12) + iInch;
                        var tCm = tInch * 2.54;
                        var tM = tCm / 100;

                        var bmi = iWt / (tM * tM);

                        String category;
                        if (bmi < 18.5) {
                          category = "Underweight 😔";
                          bgColor = Colors.blue.shade200;
                        } else if (bmi >= 18.5 && bmi < 25) {
                          category = "Normal ✅";
                          bgColor=Colors.green.shade200;
                        } else if (bmi >= 25 && bmi < 30) {
                          category = "Overweight ⚠️";
                          bgColor = Colors.orange.shade200;
                        } else {
                          category = "Obese 🚨";
                          bgColor = Colors.red.shade200;
                        }

                        setState(() {
                          result =
                              "Your BMI is ${bmi.toStringAsFixed(2)}\nCategory: $category";
                        });
                      } else {
                        setState(() {
                          result = "Please fill all fields";
                        });
                      }
                    },
                    child: Text('Calculate'),
                  ),

                  Text(result, style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
