import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GroupA & GroupB App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _groupANameController = TextEditingController();
  final TextEditingController _groupAAgeController = TextEditingController();
  final TextEditingController _groupAGenderController = TextEditingController();
  final TextEditingController _groupALocationController = TextEditingController();

  final TextEditingController _groupBNameController = TextEditingController();
  final TextEditingController _groupBAgeController = TextEditingController();

  List<Map<String, String>> groupBList = [];

  final CollectionReference groupACollection =
      FirebaseFirestore.instance.collection('groupA');

  void _addGroupBMember() {
    String name = _groupBNameController.text.trim();
    String age = _groupBAgeController.text.trim();
    if (name.isEmpty || age.isEmpty) return;

    setState(() {
      groupBList.add({'name': name, 'age': age});
    });

    _groupBNameController.clear();
    _groupBAgeController.clear();
  }

  Future<void> _saveGroupA() async {
    String name = _groupANameController.text.trim();
    String age = _groupAAgeController.text.trim();
    String gender = _groupAGenderController.text.trim();
    String location = _groupALocationController.text.trim();

    if (name.isEmpty) return;

    DocumentReference docRef = await groupACollection.add({
      'name': name,
      'age': age,
      'gender': gender,
      'location': location,
    });

    for (var b in groupBList) {
      await docRef.collection('groupB').add({
        'name': b['name'],
        'age': b['age'],
      });
    }

    setState(() {
      _groupANameController.clear();
      _groupAAgeController.clear();
      _groupAGenderController.clear();
      _groupALocationController.clear();
      groupBList.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GroupA & GroupB App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text('Add GroupA Member', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextField(controller: _groupANameController, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: _groupAAgeController, decoration: const InputDecoration(labelText: 'Age')),
              TextField(controller: _groupAGenderController, decoration: const InputDecoration(labelText: 'Gender')),
              TextField(controller: _groupALocationController, decoration: const InputDecoration(labelText: 'Location')),
              const SizedBox(height: 20),
              const Text('Add GroupB Members', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextField(controller: _groupBNameController, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: _groupBAgeController, decoration: const InputDecoration(labelText: 'Age')),
              ElevatedButton(onPressed: _addGroupBMember, child: const Text('Add GroupB Member')),
              const SizedBox(height: 10),
              ListView.builder(
                shrinkWrap: true,
                itemCount: groupBList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(groupBList[index]['name']!),
                    subtitle: Text('Age: ${groupBList[index]['age']}'),
                  );
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _saveGroupA, child: const Text('Save GroupA')),
              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 10),
              const Text('All GroupA Members', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              StreamBuilder<QuerySnapshot>(
                stream: groupACollection.snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const CircularProgressIndicator();
                  return ListView(
                    shrinkWrap: true,
                    children: snapshot.data!.docs.map((doc) {
                      return ExpansionTile(
                        title: Text(doc['name']),
                        subtitle: Text('Age: ${doc['age']}, Gender: ${doc['gender']}'),
                        children: [
                          StreamBuilder<QuerySnapshot>(
                            stream: doc.reference.collection('groupB').snapshots(),
                            builder: (context, bSnapshot) {
                              if (!bSnapshot.hasData) return const CircularProgressIndicator();
                              return Column(
                                children: bSnapshot.data!.docs.map((bDoc) {
                                  return ListTile(
                                    title: Text(bDoc['name']),
                                    subtitle: Text('Age: ${bDoc['age']}'),
                                  );
                                }).toList(),
                              );
                            },
                          )
                        ],
                      );
                    }).toList(),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
