import 'package:flutter/material.dart';
import 'package:hackaton/model/doctor_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hackaton/screens/appointment.dart';

class doctors extends StatefulWidget {
  const doctors({super.key});

  @override
  State<doctors> createState() => _doctorsState();
}

class _doctorsState extends State<doctors> {
  CollectionReference users = FirebaseFirestore.instance.collection(
    'appointments',
  );
  Future<void> addUser(String name) async {
    try {
      // Navigate to another screen after successful addition
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AppointmentScreen(userId: name),
        ),
      );
    } catch (error) {
      print("Failed to add user: $error");
    }
  }

  List<String> category = [
    "all",
    "General",
    "cardiologist",
    "gyneologist",
    "neorologist",
  ];
  final List<Doctor> doctors = [
    Doctor(
      name: 'Dr. David Patel',
      location: 'Cardiology Center,Usa',
      designation: 'Cardiologist',
      imagePath: 'assets/images/David.png',
    ),
    Doctor(
      name: 'Dr. Jessica Truner',
      location: 'Karachi, Pakistan',
      designation: 'Gyneocologist',
      imagePath: 'assets/images/Jessica.png',
    ),
    Doctor(
      name: 'Dr. Michael johnson',
      location: 'Maple Associates ,NY',
      designation: 'Orthopedic Surgery',
      imagePath: 'assets/images/Cameron.png',
    ),
    Doctor(
      name: 'Dr. Emily Walker',
      location: 'Washington, Dc',
      designation: 'Pediatrics',
      imagePath: 'assets/images/Emily.png',
    ),
    Doctor(
      name: 'Dr. Arif',
      location: 'Karachi, Pakistan',
      designation: 'Cardiologist',
      imagePath: 'assets/images/arif.jpg',
    ),
    Doctor(
      name: 'Dr. Rauf',
      location: 'Karachi, Pakistan',
      designation: 'General Physician',
      imagePath: 'assets/images/rauf.jpg',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "All Doctors",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
      ),
      body: Column(
        children: [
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

          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: category.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Container(
                    child: Text(category[index]),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                );
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "532 found",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              Text("Defualt", style: TextStyle(color: Colors.grey)),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                final doctor = doctors[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () {
                        addUser(doctor.name);
                      },
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              bottomLeft: Radius.circular(12),
                            ),
                            child: Image.asset(
                              doctor.imagePath,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),

                          // Doctor Info
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    doctor.name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    doctor.designation,
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    doctor.location,
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
