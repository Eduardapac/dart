import 'package:flutter/material.dart';

void main() => runApp(const TestApp());

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const InitialScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class InitialScreen extends StatefulWidget{
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
 
}

class _InitialScreenState extends State<InitialScreen> {

  String _textField = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar: AppBar(
        backgroundColor: Color(00000),
        title: Text('Bhaskara Calculator'),
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
          children: [
        
            Text(_textField),

            Padding(padding: const EdgeInsets.symmetric(
              vertical: 10,),
            ),
        
            TextField(
              onChanged: (value){
                setState(() {
                   _textField = value;
                });
              },
              decoration: InputDecoration(
                label: Text('Entre com o nome'), border: OutlineInputBorder()),
            ),
        
            ElevatedButton(
              onPressed: (){
        
              },
              child: Icon(Icons.home)
              ),
        
          ],
        
        ),
      );
  }
}