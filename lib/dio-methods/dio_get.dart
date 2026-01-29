import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class DioExample extends StatefulWidget {
  const DioExample({super.key});

  @override
  State<DioExample> createState() => _DioExampleState();
}

class _DioExampleState extends State<DioExample> {
  String result = 'No data yet';
  final Dio dio = Dio();

  Future<void> fetchUser() async {
    try {
      final response = await dio.get('https://jsonplaceholder.typicode.com/users/1');

      if (response.statusCode == 200) {
        final data = response.data;
        setState(() {
          result = 'Name: ${data['name']}, Email: ${data['email']}';
        });
      } else {
        setState(() {
          result = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    }
  }

  Future<void> fetchUserWithPosts() async {
    try {
      final response = await dio.get('https://jsonplaceholder.typicode.com/comments?postId=1');

      if (response.statusCode == 200) {
        final data = response.data;
        setState(() {
          result = 'Name: ${data['name']}, Email: ${data['email']}';
        });
      } else {
        setState(() {
          result = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dio API Call')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: fetchUser,
              child: const Text('Fetch User'),
            ),
            const SizedBox(height: 20),
            Text(result),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: fetchUserWithPosts,
              child: const Text('Fetch User Second'),
            ),
            const SizedBox(height: 20),
            Text(result),
          ],
        ),
      ),
    );
  }
}

