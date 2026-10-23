import 'package:flutter/material.dart';
void main() {

  runApp (MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expanded',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Expanded'),
        ),
        body:
        Column (
          children:
          [
            Container_kotakUji (Colors.amber, 150, 'Normal'),
            Flexible(
                fit:
                FlexFit.tight,
                flex: 1,
                child: Container_kotakUji(Colors.green, 100, 'Flexible')),
            Expanded (flex: 2, child: Container_kotakUji (Colors.blue, 250, 'Expanded'))
          ],
      ),
      ),
    );
  }
}

Container_kotakUji (Color warna, double tinggi, String teks) {
  return Container(
    width:
    double.infinity,
    height:
    tinggi,
    color:
    warna,
    alignment: const Alignment (0.0, 0.0),
    child:
    Text (
      teks,
      style: const TextStyle (fontSize: 30, color: Colors.white),
    ),
  );
}
