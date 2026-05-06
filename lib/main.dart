import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String displayText = "Press button to fetch data";

  final Dio dio = Dio();

  Future<void> fetchData() async {
    try {
      Response response = await dio.get(
        'https://jsonplaceholder.typicode.com/posts/1',
      );

      if (response.statusCode == 200) {
    
        String title = response.data['title'];

        setState(() {
          displayText = title;
        });
      } else {
        setState(() {
          displayText = "Error: Server responded with ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        displayText = "Error fetching data";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GET API with Dio"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Text display area
              Text(
                displayText,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 20),

              // Button
              ElevatedButton(
                onPressed: fetchData,
                child: const Text("Fetch Data"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}