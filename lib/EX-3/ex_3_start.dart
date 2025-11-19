import 'package:flutter/material.dart';

List<String> images = [
  "assets/w4-s2/bird.jpg",
  "assets/w4-s2/bird2.jpg",
  "assets/w4-s2/insect.jpg",
  "assets/w4-s2/girl.jpg",
  "assets/w4-s2/man.jpg",
];

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner:
        false, // Why this line ? Can you explain it ? // because we don't wanna see the debug banner anymore
    home: ImageNavigator(),
  ),
);

class ImageNavigator extends StatefulWidget {
  const ImageNavigator({super.key});

  @override
  State<ImageNavigator> createState() => _ImageNavigatorState();
}

class _ImageNavigatorState extends State<ImageNavigator> {
  int count = 0;
  void nextImage() {
    setState(() {
      count = (count + 1) % images.length;
    });
  }
  void prevImage() {
    setState(() {
      count = (count - 1 + images.length) % images.length;
    });
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: prevImage,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: nextImage,
            ),
          ),
        ],
      ),
      body: Image.asset(images[count]));
  }
}
