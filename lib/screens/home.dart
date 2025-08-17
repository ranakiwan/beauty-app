import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'service.dart';
import 'package:dio/dio.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isGridView = false;
  String name = "Guest";
  String mail = "";
  List<dynamic> internetData = [];
  File? _imageFile;


  Future<void> loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? storedName = prefs.getString('name');
    String? storedMail = prefs.getString('email');
    String? imagePath = prefs.getString('saved_profile_image_path');

    setState(() {
      if (storedName != null) name = storedName;
      if (storedMail != null) mail = storedMail;
      if (imagePath != null && File(imagePath).existsSync()) {
        _imageFile = File(imagePath);
      }
    });
  }

  void fetch() async {
    final dio = Dio();
    try {
      final response = await dio.get("https://dummyjson.com/products");
      setState(() {
        internetData = response.data['products'];
      });
    } catch (e) {
      print("Error fetching data: $e");
    }
  }
  Widget _buildAppDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Container(
        padding: EdgeInsets.only(top: 30,left: 15,right: 15),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.blue[100],
                  backgroundImage: _imageFile != null ? FileImage(_imageFile!) : null,
                  child: _imageFile == null
                      ? const Icon(Icons.person, size: 32, color: Colors.blue)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name.isEmpty ? 'Guest' : name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        mail.isEmpty ? '—' : mail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            const ListTile(
              leading: Icon(Icons.credit_card),
              title: Text('Payment Method'),
            ),
            const ListTile(
              leading: Icon(Icons.location_on_outlined),
              title: Text('Address'),
            ),
            const ListTile(
              leading: Icon(Icons.notifications_none),
              title: Text('Notification'),
            ),
            const ListTile(
              leading: Icon(Icons.local_offer_outlined),
              title: Text('Offers'),
            ),
            const ListTile(
              leading: Icon(Icons.group_outlined),
              title: Text('Refer a Friend'),
            ),
            const ListTile(
              leading: Icon(Icons.phone_outlined),
              title: Text('Support'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    fetch();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        drawer: _buildAppDrawer(context),
        body: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                decoration: BoxDecoration(
                  color: Colors.blue[200],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            _scaffoldKey.currentState?.openDrawer();
                          },
                          icon: const Icon(Icons.menu),
                        ),
                        IconButton(
                          onPressed: () {
                            print("Bell button pressed");
                          },
                          icon: const Icon(Icons.notifications),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            print("Map button pressed");
                          },
                          icon: const Icon(Icons.map_rounded),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Deliver to'),
                            Text('Select your location'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Stack(
              children: [
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.blue[200],
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                ),
                Center(
                  child: Image.asset(
                    'assets/images/advertisement.jpg',
                    width: 250,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(padding: const EdgeInsets.only(left: 8.0),child: const Text(
                    'Our products',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),),
                  
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Open menu',
                        color: !isGridView ? Colors.amber : Colors.black,
                        onPressed: () {
                          setState(() {
                            isGridView = false;
                          });
                        },
                        icon: const Icon(Icons.menu),
                      ),
                      IconButton(
                        tooltip: 'Open window view',
                        color: isGridView ? Colors.amber : Colors.black,
                        onPressed: () {
                          setState(() {
                            isGridView = true;
                          });
                        },
                        icon: const Icon(Icons.window),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: isGridView
                    ? GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        children: internetData.asMap().entries.map((entry) {
                          final index = entry.key;
                          final product = entry.value;
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ServicePage(pageIndex: index),
                                ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                //border: Border.all(color: Colors.black, width: 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                children: [
                                  Image.network(
                                    product['images'][0] ?? '',
                                    width: double.infinity,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    product['title'] ?? 'No Title',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [
                                    Text("\$${product['price']?.toString() ?? 'No Price'}"),
                                  Row(
                                    
                                    children: [
                                      const Icon(Icons.star_rate,
                                          color: Colors.yellow, size: 16),
                                      Text(product['rating']?.toString() ??
                                          'No Rating'),
                                    ],
                                  ),]),
                                  
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      )
                    : ListView(
                        children: internetData.asMap().entries.map((entry) {
                          final index = entry.key;
                          final product = entry.value;
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ServicePage(pageIndex: index),
                                ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.grey, width: 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.all(8.0),
                              margin: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Image.network(
                                    product['images'][0] ?? '',
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product['title'] ?? 'No Title',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold),
                                        ),
                                        Text("\$${product['price']?.toString() ?? 'No Price'}"),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                const Icon(Icons.star_rate,
                                                    color: Colors.yellow,
                                                    size: 16),
                                                Text(product['rating']
                                                        ?.toString() ??
                                                    'No Rating'),
                                              ],
                                            ),
                                            Text(
                                              "${product['discountPercentage'] ?? 'No Offer'}%",
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
