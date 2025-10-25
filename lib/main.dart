import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double size = 0;
  String inputValue = "";
  String calculatedvalue = "";
  String operator = "";

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size.width / 5;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "CALCULATOR",
            style: TextStyle(
              fontStyle: FontStyle.italic,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.grey,
        ),
        backgroundColor: Colors.black,
        body: Column(
          children: [
            SizedBox(height: 150),
            Container(
              alignment: Alignment.bottomRight,
              child: Text(
                inputValue,
                style: TextStyle(color: Colors.white, fontSize: 50),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    calcButton('7', Colors.white38),
                    calcButton('8', Colors.white38),
                    calcButton('9', Colors.white38),
                    calcButton('/', Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calcButton('4', Colors.white38),
                    calcButton('5', Colors.white38),
                    calcButton('6', Colors.white38),
                    calcButton('*', Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calcButton('1', Colors.white38),
                    calcButton('2', Colors.white38),
                    calcButton('3', Colors.white38),
                    calcButton('-', Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calcButton('0', Colors.white38),
                    calcButton('.', Colors.white38),
                    calcButton('=', Colors.orange),
                    calcButton('+', Colors.orange),
                  ],
                ),
              ],
            ),
            calcButton("Clear", Colors.black),
          ],
        ),
      ),
    );
  }

  Widget calcButton(String text, Color bgColor) {
    return InkWell(
      onTap: () {
        if (text == "Clear") {
          setState(() {
            inputValue = "";
            calculatedvalue = "";
            operator = "";
          });
        } else if (text == "+" || text == "-" || text == "*" || text == "/") {
          setState(() {
            calculatedvalue = inputValue;
            inputValue = "";
            operator = text;
          });
        } else if (text == "=") {
          setState(() {
            // inputValue = inputValue + text;
            double calc = double.parse(calculatedvalue);
            double input = double.parse(inputValue);

            if (operator == "+") {
              inputValue = (calc + input).toString();
            } else if (operator == "-") {
              inputValue = (calc - input).toString();
            } else if (operator == "*") {
              inputValue = (calc * input).toString();
            } else if (operator == "/") {
              inputValue = (calc / input).toString();
            }
          });
        } else {
          setState(() {
            inputValue = inputValue + text;
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(15),
        ),
        margin: EdgeInsets.all(7),
        height: size,
        width: size,
        alignment: Alignment.center,
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 30)),
      ),
    );
  }
}
