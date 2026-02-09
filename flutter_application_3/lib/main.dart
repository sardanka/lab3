import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar( backgroundColor: Colors.teal,
        title: Text("Lab 3: Layout Basics", style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold,),),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration( color: Colors.blue, borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(offset: Offset(2, 2), blurRadius: 6,color: Colors.black.withOpacity(0.2),),],
              ),
              child: const Center(
                child: Text("Welcome to Flutter!", style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold,), textAlign: TextAlign.center,),
              ),
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20,),
              decoration: BoxDecoration(color: Colors.green,
                borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white, width: 2,),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Left Text", style: TextStyle(color: Colors.white, fontSize: 16,),),
                  Text("Right Text", style: TextStyle(color: Colors.white,fontSize: 16,),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

