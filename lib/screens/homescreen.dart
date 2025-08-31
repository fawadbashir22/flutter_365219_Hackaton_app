import 'package:flutter/material.dart';
import 'package:hackaton/screens/doctors.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final List<String> imagePaths = [
    'assets/images/Card 01.png',
    'assets/images/Card 02.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30.0),
            child: Text("Location", style: TextStyle(color: Colors.grey)),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.location_on),
              SizedBox(width: 8),
              Text('Seattle,Usa'),
              Icon(Icons.expand_more),
              SizedBox(width: 250),
              Icon(Icons.alarm),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search Doctor",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => doctors()),
              );
            },
            child: Center(
              child: Image.asset(
                'assets/images/Banner.png',
                width: 300,
                height: 250,
              ),
            ),
          ),

          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Categories",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              Text("see all", style: TextStyle(color: Colors.grey)),
            ],
          ),

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.asset('assets/images/Tab 01.png'),
              Image.asset('assets/images/Tab 02.png'),
              Image.asset('assets/images/Tab 03.png'),
              Image.asset('assets/images/Tab 04.png'),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.asset('assets/images/Tab 05.png'),
              Image.asset('assets/images/Tab 06.png'),
              Image.asset('assets/images/Tab 07.png'),
              Image.asset('assets/images/Tab 08.png'),
            ],
          ),
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Nearby Medical Centers",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              Text("see all", style: TextStyle(color: Colors.grey)),
            ],
          ),

          SizedBox(
            height: 120, // control vertical height
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: imagePaths.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    imagePaths[index],
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false, // hide selected labels
        showUnselectedLabels: false,

        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: 'Location',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
