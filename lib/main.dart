import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MemoryGame(),
    );
  }
}

class MemoryGame extends StatefulWidget {
  const MemoryGame({super.key});

  @override
  State<MemoryGame> createState() => _MemoryGameState();
}

class _MemoryGameState extends State<MemoryGame> {
  List<String> emojis = [
    "🐶","🐶","🍓","🍓","🌸","🌸","👑","👑",
    "🍕","🍕","🫐","🫐","🌷","🌷","🐬","🐬"
  ];

  late List<bool> revealed;
  int? firstIndex;
  int? secondIndex;

  @override
  void initState() {
    super.initState();
    emojis.shuffle(Random());
    revealed = List.filled(emojis.length, false);
  }

  void onTap(int index) {
    if (revealed[index] || secondIndex != null) return;

    setState(() {
      revealed[index] = true;

      if (firstIndex == null) {
        firstIndex = index;
      } else {
        secondIndex = index;

        if (emojis[firstIndex!] == emojis[secondIndex!]) {
          firstIndex = null;
          secondIndex = null;
        } else {
          Timer(const Duration(milliseconds: 400), () {
            setState(() {
              revealed[firstIndex!] = false;
              revealed[secondIndex!] = false;
              firstIndex = null;
              secondIndex = null;
            });
          });
        }
      }
    });
  }

  void resetGame() {
    setState(() {
      emojis.shuffle(Random());
      revealed = List.filled(emojis.length, false);
      firstIndex = null;
      secondIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    const cardBackColor = Color(0xFFFF8FAB); 

    return Scaffold(
      backgroundColor: const Color(0xFFFFE5EC), 

      appBar: AppBar(
        title:const Text(
          "Memory Game",
          style: TextStyle(
            fontFamily: 'serif',
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: cardBackColor,
      ),

      body: Column(
        children: [
          const SizedBox(height: 8),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: emojis.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => onTap(index),
                  child: Container(
                    decoration: BoxDecoration(
                      color: revealed[index]
                          ? const Color(0xFFFFBDD0) 
                          : cardBackColor, // back
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        revealed[index] ? emojis[index] : "❔",
                        style: const TextStyle(fontSize: 26),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 8),
            child: ElevatedButton(
              onPressed: resetGame,
              style: ElevatedButton.styleFrom(
                backgroundColor: cardBackColor,
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 12),
              ),
              child: const Text(
                "Restart",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: cardBackColor,
            child: const Column(
              children: [
                Text(
                  "Vainavi Venkat",
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  "Roll No: 160124737093",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}