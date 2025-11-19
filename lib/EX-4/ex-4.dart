import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffa9d453),

      body: Column(
        children: const [
          ScoreBars(title: "My score in Flutter"),

          ScoreBars(title: "My score in Dart"),

          ScoreBars(title: "My score in React"),
        ],
      ),
    );
  }
}

class ScoreBars extends StatefulWidget {
  final String title;

  const ScoreBars({super.key, required this.title});

  @override
  State<ScoreBars> createState() => _ScoreBarsState();
}

class _ScoreBarsState extends State<ScoreBars> {
  int score = 40;
  final int maxScore = 100;

  void increase() {
    setState(() {
      if (score < maxScore) score += 10;
    });
  }

  void decrease() {
    setState(() {
      if (score > 0) score -= 10;
    });
  }

  Color get progressColor {
    double percent = score / maxScore;

    if (percent >= 0.8) {
      return const Color(0xff1b5e20);
    } else if (percent >= 0.4) {
      return const Color(0xff4caf50);
    } else {
      return const Color(0xff81c784);
    }
  }

  @override
  Widget build(BuildContext context) {
    double barWidth = MediaQuery.of(context).size.width * 0.7;
    double filledWidth = (score / maxScore) * barWidth;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      margin: EdgeInsets.all(10),
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),

      child: Column(
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 26,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: decrease, 
                icon: const Icon(
                  Icons.remove
                  )
                ),
              IconButton(
                onPressed: increase, 
                icon: const Icon(
                  Icons.add
                )
              ),
            ],
          ),

          const SizedBox(height: 20),

          Stack(
            children: [
              Container(
                width: barWidth,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey),
                ),
              ),

              Container(
                width: filledWidth,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: progressColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
