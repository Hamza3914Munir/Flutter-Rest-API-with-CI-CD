import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserTab extends StatefulWidget {
  final String userName;
  const UserTab({required this.userName, Key? key}) : super(key: key);

  @override
  State<UserTab> createState() => _UserTabState();
}

class _UserTabState extends State<UserTab> {
  late String displayName;
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    displayName = widget. userName;
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    final savedName = prefs.getString('userName');
    if (savedName != null) {
      setState(() {
        displayName = savedName;
        _nameController.text = savedName;
      });
    } else {
      setState(() {
        _nameController.text = displayName;
      });
    }
  }

  Future<void> _saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', name);
    setState(() {
      displayName = name;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Name updated successfully'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 40),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue[100],
            ),
            padding: EdgeInsets.all(20.0),
            child: Icon(
              Icons.person,
              size: 80,
              color: Colors.blue,
            ),
          ),
          SizedBox(height: 30),
          Text(
            'Welcome! ',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          Text(
            displayName,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.blue,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 40),
          Divider(),
          SizedBox(height: 20),
          Text(
            'Update Your Name',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight. w600,
            ),
          ),
          SizedBox(height:  16),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: 'Enter your name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius. circular(8.0),
              ),
              prefixIcon: Icon(Icons.edit),
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton. icon(
            onPressed: () {
              if (_nameController.text.isNotEmpty) {
                _saveUserName(_nameController.text);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:  Text('Please enter a name'),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
            icon: Icon(Icons.save),
            label: Text('Save Name'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
          ),
          SizedBox(height: 40),
          Divider(),
          SizedBox(height: 20),
          Text(
            'App Information',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height:  16),
          Card(
            elevation: 2,
            child:  Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment. start,
                children: [
                  ListTile(
                    leading: Icon(Icons.info, color: Colors.blue),
                    title: Text('App Name'),
                    subtitle: Text('Product Catalog'),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.shopping_bag, color: Colors.blue),
                    title: Text('Purpose'),
                    subtitle: Text('Browse and manage products'),
                  ),
                  Divider(),
                  ListTile(
                    leading:  Icon(Icons.api, color: Colors.blue),
                    title: Text('API Used'),
                    subtitle: Text('DummyJSON API'),
                  ),
                  Divider(),
                  ListTile(
                    leading:  Icon(Icons.storage, color: Colors.blue),
                    title: Text('Data Storage'),
                    subtitle: Text('SharedPreferences (Local)'),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}