import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';

class CreateBloodRequestScreen extends StatefulWidget {
  const CreateBloodRequestScreen({super.key});

  @override
  State<CreateBloodRequestScreen> createState() =>
      _CreateBloodRequestScreenState();
}

class _CreateBloodRequestScreenState extends State<CreateBloodRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _bloodGroupController = TextEditingController();
  final _patientNameController = TextEditingController();
  final _hospitalNameController = TextEditingController();
  final _contactNumberController = TextEditingController();
  bool _isLoading = false;

  Future<void> _submitRequest() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      try {
        await FirebaseFirestore.instance.collection('bloodRequests').add({
          'bloodGroup': _bloodGroupController.text,
          'patientName': _patientNameController.text,
          'hospitalName': _hospitalNameController.text,
          'contactNumber': _contactNumberController.text,
          'timestamp': FieldValue.serverTimestamp(),
        });
        if (mounted) {
          context.pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('আবেদন জমা দিতে সমস্যা হয়েছে: $e')),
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
        title: const Text('নতুন রক্তের আবেদন'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _bloodGroupController,
                decoration: const InputDecoration(labelText: 'রক্তের গ্রুপ'),
                validator: (value) => value!.isEmpty ? 'রক্তের গ্রুপ দিন' : null,
              ),
              TextFormField(
                controller: _patientNameController,
                decoration: const InputDecoration(labelText: 'রোগীর নাম'),
                validator: (value) => value!.isEmpty ? 'রোগীর নাম দিন' : null,
              ),
              TextFormField(
                controller: _hospitalNameController,
                decoration: const InputDecoration(labelText: 'হাসপাতালের নাম'),
                validator: (value) => value!.isEmpty ? 'হাসপাতালের নাম দিন' : null,
              ),
              TextFormField(
                controller: _contactNumberController,
                decoration: const InputDecoration(labelText: 'যোগাযোগের নম্বর'),
                validator: (value) => value!.isEmpty ? 'যোগাযোগের নম্বর দিন' : null,
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _submitRequest,
                      child: const Text('জমা দিন'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
