import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Play Dice",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
        // You can also build the ColorScheme by hand:
        // colorScheme: ColorScheme(
        //   brightness: Brightness.dark,
        //   primary: Colors.red,
        //   onPrimary: Colors.white,
        //   secondary: secondary,
        //   onSecondary: onSecondary,
        //   error: error,
        //   onError: onError,
        //   surface: surface,
        //   onSurface: onSurface,
        // ),
      ),
      home: const PlayDice(),
    );
  }
}

class PlayDice extends StatefulWidget {
  const PlayDice({super.key});

  @override
  State<PlayDice> createState() => _PlayDiceState();
}

class _PlayDiceState extends State<PlayDice> {
  int value1 = 1;
  int value2 = 1;
  int total = 2;

  void reset() {
    setState(() {
      value1 = 1;
      value2 = 1;
      total = 2;
    });
  }

  void roll() {
    setState(() {
      value1 = Random().nextInt(6) + 1;
      value2 = Random().nextInt(6) + 1;
      total = value1 + value2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("hello world"),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("total is $total"),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("$value1"),
                const SizedBox(width: 10),
                Text("$value2"),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: roll,
                    child: const Text("roll"),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: ElevatedButton(
                    onPressed: reset,
                    child: const Text("reset"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ❌ Attempt 1: the same screen as a StatelessWidget.
// The variables change and the print messages appear in the console,
// but the screen never updates, because nothing tells Flutter to rebuild.
// (The constructor can't be const here: a const widget can't have fields that change.)
//
// class PlayDice extends StatelessWidget {
//   PlayDice({super.key});
//
//   int value1 = 1;
//   int value2 = 1;
//   int total = 2;
//
//   void reset() {
//     value1 = 1;
//     value2 = 1;
//     total = 2;
//     print("we are in reset");
//   }
//
//   void roll() {
//     value1 = Random().nextInt(6) + 1;
//     value2 = Random().nextInt(6) + 1;
//     total = value1 + value2;
//     print("we are in roll");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("hello world"),
//         backgroundColor: Theme.of(context).colorScheme.primary,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("total is $total"),
//             const SizedBox(height: 50),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Text("$value1"),
//                 const SizedBox(width: 10),
//                 Text("$value2"),
//               ],
//             ),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: roll,
//                     child: const Text("roll"),
//                   ),
//                 ),
//                 const SizedBox(width: 20),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: reset,
//                     child: const Text("reset"),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
