import 'dart:convert';
import 'package:flipzone/card.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;



void main() {
  runApp(MaterialApp(home: const MyApp()));
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});


  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Future<List> fetchData() async {
    final url = Uri.parse('https://dummyjson.com/products');
    final response = await http.get(url);
     final Map<String, dynamic> data = jsonDecode(response.body);
     return data['products'];
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children:[
            Text('Flipzone'),
            SizedBox(width:200),
            CircleAvatar(
              backgroundColor: const Color.fromARGB(255, 207, 207, 207),
              child: IconButton(onPressed: (){}, 
              icon: Icon(Icons.shopping_bag)),
            )
          ]
        )
      ),
      body: FutureBuilder(future: fetchData(), builder: (context, snapshot) {
        if (snapshot.connectionState==ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return ListView.builder(scrollDirection: Axis.vertical, itemCount: snapshot.data!.length, itemBuilder:  (context, index) {
            
            
            return ShoppingContainer(description: snapshot.data![index]['description']?.toString() ?? '',price: snapshot.data![index]['price']?.toString() ?? '',title: snapshot.data![index]['title']?.toString() ?? '',imageUrl: snapshot.data![index]['thumbnail']?.toString() ?? '',brand: snapshot.data![index]['brand']?.toString() ?? '',category: snapshot.data![index]['category']?.toString() ?? '',warrantyInformation: snapshot.data![index]['warrantyInformation']?.toString() ?? '',returnPolicy: snapshot.data![index]['returnPolicy']?.toString() ?? '',availability: snapshot.data![index]['availabilityStatus']?.toString() ?? '',);
          });
        }
        
      }),
    );
  }
}