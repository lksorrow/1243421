import 'package:flutter/material.dart';

void main() {
  runApp(const AnimatedCardApp());
}

class AnimatedCardApp extends StatelessWidget {
  const AnimatedCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Анимированная карточка',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isExpanded = false;
  bool isTapped = false;

  final Color initialColor = Colors.blue.shade100;
  final Color expandedColor = Colors.purple.shade200;

  final double initialWidth = 200.0;
  final double initialHeight = 150.0;
  final double expandedWidth = 300.0;
  final double expandedHeight = 250.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Анимированная карточка'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  isExpanded = !isExpanded;
                  isTapped = true;
                  
                  Future.delayed(const Duration(milliseconds: 300), () {
                    setState(() {
                      isTapped = false;
                    });
                  });
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                width: isExpanded ? expandedWidth : initialWidth,
                height: isExpanded ? expandedHeight : initialHeight,
                decoration: BoxDecoration(
                  color: isExpanded ? expandedColor : initialColor,
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: isExpanded ? 8 : 3,
                      blurRadius: isExpanded ? 15 : 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                  border: isTapped
                      ? Border.all(color: Colors.deepPurple, width: 3)
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      padding: EdgeInsets.all(isExpanded ? 16.0 : 8.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                        size: isExpanded ? 40 : 30,
                        color: isExpanded ? Colors.purple : Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isExpanded ? 'Свернуть' : 'Развернуть',
                      style: TextStyle(
                        fontSize: isExpanded ? 22 : 18,
                        fontWeight: FontWeight.bold,
                        color: isExpanded ? Colors.deepPurple : Colors.blue.shade800,
                      ),
                    ),
                    if (isExpanded) ...[
                      const SizedBox(height: 12),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          '',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            
          
           
         
          ],
        ),
      ),
    );
  }
}