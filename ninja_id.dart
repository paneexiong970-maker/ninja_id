 import 'package:flutter/material.dart';

 void main() => runApp(MaterialApp(
  home:NinjaCard()
 ));

class NinjaCard extends StatelessWidget {
  @override
  Widget build(BuildContext Context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ninja ID Card'),
      ),
    );
  }
}