import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:go_router/go_router.dart';

class DonorRegistrationScreen extends StatefulWidget {
  const DonorRegistrationScreen({super.key});

  @override
  State<DonorRegistrationScreen> createState() => _DonorRegistrationScreenState();
}

class _DonorRegistrationScreenState extends State<DonorRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _bloodGroupController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: _emailController.text,
          password: _passwordController.text,
        );

        // Get FCM token
        String? token = await FirebaseMessaging.instance.getToken();

        await FirebaseFirestore.instance
            .collection('donors')
            .doc(userCredential.user!.uid)
            .set({
          'name': _nameController.text,
          'bloodGroup': _bloodGroupController.text,
          'phone': _phoneController.text,
          'address': _addressController.text,
          'email': _emailController.text,
          'fcmToken': token,
        });
        if (mounted) {
          context.go('/');
        }
      } on FirebaseAuthException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message ?? 'নিবন্ধন ব্যর্থ হয়েছে')),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('রক্তদাতা নিবন্ধন'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'নাম'),
                validator: (value) =>
                    value!.isEmpty ? 'অনুগ্রহ করে আপনার নাম লিখুন' : null,
              ),
              TextFormField(
                controller: _bloodGroupController,
                decoration: const InputDecoration(labelText: 'রক্তের গ্রুপ'),
                validator: (value) =>
                    value!.isEmpty ? 'অনুগ্রহ করে আপনার রক্তের গ্রুপ লিখুন' : null,
              ),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'যোগাযোগ নম্বর'),
                validator: (value) =>
                    value!.isEmpty ? 'অনুগ্রহ করে আপনার যোগাযোগ নম্বর লিখুন' : null,
              ),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(labelText: 'ঠিকানা'),
                validator: (value) =>
                    value!.isEmpty ? 'অনুগ্রহ করে আপনার ঠিকানা লিখুন' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'ইমেইল'),
                validator: (value) =>
                    value!.isEmpty ? 'অনুগ্রহ করে আপনার ইমেইল লিখুন' : null,
              ),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'পাসওয়ার্ড'),
                validator: (value) =>
                    value!.isEmpty ? 'অনুগ্রহ করে আপনার পাসওয়ার্ড লিখুন' : null,
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _register,
                      child: const Text('নিবন্ধন করুন'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
