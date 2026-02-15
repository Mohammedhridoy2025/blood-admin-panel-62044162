import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? _user;
  Map<String, dynamic>? _userData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    _user = FirebaseAuth.instance.currentUser;
    if (_user != null) {
      DocumentSnapshot userData = await FirebaseFirestore.instance
          .collection('donors')
          .doc(_user!.uid)
          .get();
      if (mounted) {
        setState(() {
          _userData = userData.data() as Map<String, dynamic>?;
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('প্রোফাইল'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _userData == null
              ? const Center(child: Text('ব্যবহারকারীর ডেটা পাওয়া যায়নি।'))
              : ListView(
                  padding: const EdgeInsets.all(16.0),
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      child: Icon(Icons.person, size: 50),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        _userData!['name'] ?? 'নাম নেই',
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ListTile(
                      leading: const Icon(Icons.bloodtype),
                      title: const Text('রক্তের গ্রুপ'),
                      subtitle: Text(_userData!['bloodGroup'] ?? 'N/A'),
                    ),
                    ListTile(
                      leading: const Icon(Icons.phone),
                      title: const Text('যোগাযোগ নম্বর'),
                      subtitle: Text(_userData!['phone'] ?? 'N/A'),
                    ),
                    ListTile(
                      leading: const Icon(Icons.location_on),
                      title: const Text('ঠিকানা'),
                      subtitle: Text(_userData!['address'] ?? 'N/A'),
                    ),
                    ListTile(
                      leading: const Icon(Icons.email),
                      title: const Text('ইমেইল'),
                      subtitle: Text(_userData!['email'] ?? 'N/A'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.logout, color: Colors.red),
                      title: const Text('লগ আউট',
                          style: TextStyle(color: Colors.red)),
                      onTap: _logout,
                    ),
                  ],
                ),
    );
  }
}
