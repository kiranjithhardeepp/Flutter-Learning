import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.amber),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ToggleHeart(colorPicker: const Color.fromARGB(255, 243, 142, 10)),

              SizedBox(height: 8),
              ToggleHeart(colorPicker: Colors.green),

              SizedBox(height: 8),
              ToggleHeart(colorPicker: Colors.blue),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(label: 'Home', icon: Icon(Icons.home)),
            BottomNavigationBarItem(label: 'Call', icon: Icon(Icons.call)),
          ],
        ),
      ),
    );
  }
}

class ToggleHeart extends StatefulWidget {
  final Color colorPicker;
  const ToggleHeart({super.key, required this.colorPicker});

  @override
  State<ToggleHeart> createState() => _ToggleHeartState();
}

class _ToggleHeartState extends State<ToggleHeart> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 200,
        height: 60,
        color: const Color.fromARGB(255, 186, 240, 203),
        child: IconButton(
          onPressed: () {
            setState(() {
              _isPressed = !_isPressed;
            });
          },
          icon: Icon(
            Icons.favorite,
            color: _isPressed
                ? widget.colorPicker
                : const Color.fromARGB(255, 19, 9, 8),
          ),
        ),
      ),
    );
  }
}
