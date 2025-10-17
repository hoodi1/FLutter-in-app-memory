import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
    );
  }
}

const String KEYNAME = "name";

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var nameController = TextEditingController();
  String nameValue = "No Name Saved";

  @override
  void initState() {
    super.initState();
    getValue();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Pref'),
      ),
      body: Container(
        child: Center(
          child: SizedBox(
            width: 300,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: nameController,
                ),
                const SizedBox(
                  height: 11,
                ),
                ElevatedButton(
                  onPressed: () async {
                    
                    var name = nameController.text.toString();
                    
                    var prefs = await SharedPreferences.getInstance();
                    
                    prefs.setString(KEYNAME, name);
                  },
                  child: const Text('Save')),
                const SizedBox(
                  height: 11,
                ),
                Text(nameValue),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void getValue() async {

    var prefs = await SharedPreferences.getInstance();
    
    var getName = prefs.getString(KEYNAME);
    
    nameValue = getName ?? "No Value Saved";

    setState(() {
      
    });

  }
}
