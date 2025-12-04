import 'package:flutter/material.dart';

void main() {
runApp(const MyApp());
}

const double _size = 25.0;
const Color _pixelColor = Colors.yellow;
const Color _borderColor = Colors.grey;
const double _borderWidth = 1.0;
const double _borderRadius = 5.0;

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return const MaterialApp(
home: PixelFive(),
debugShowCheckedModeBanner: false,
);
}
}

class PixelFive extends StatelessWidget {
const PixelFive({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.black12,
appBar: AppBar(
title: const Text('Цифра 5 у піксельному вигляді'),
centerTitle: true,
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: _buildFive(),
),
),
);
}

List<Widget> _buildFive() {
return [
_buildRow([1, 1, 1]), // верхня лінія
_buildRow([1, 0, 0]), // ліва верхня
_buildRow([1, 1, 1]), // середня
_buildRow([0, 0, 1]), // права нижня
_buildRow([1, 1, 1]), // нижня
];
}

Widget _buildRow(List<int> pattern) {
return Row(
mainAxisAlignment: MainAxisAlignment.center,
children: pattern.map((cell) {
return cell == 1 ? _buildPixel() : _buildEmpty();
}).toList(),
);
}

Widget _buildPixel() {
return Container(
width: _size,
height: _size,
margin: const EdgeInsets.all(2),
decoration: BoxDecoration(
color: _pixelColor,
border: Border.all(color: _borderColor, width: _borderWidth),
borderRadius: BorderRadius.circular(_borderRadius),
),
);
}

Widget _buildEmpty() {
return SizedBox(
width: _size,
height: _size,
child: Container(),
);
}
}
