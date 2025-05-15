import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditPersonalInfoPage extends StatefulWidget {
  final String initialName;
  final String initialEmail;

  const EditPersonalInfoPage({
    super.key,
    required this.initialName,
    required this.initialEmail,
  });

  @override
  State<EditPersonalInfoPage> createState() => _EditPersonalInfoPageState();
}

class _EditPersonalInfoPageState extends State<EditPersonalInfoPage> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _email;
  // String _height = "175 cm"; // Static for now
  // String _weight = "70 kg";  // Static for now
  // String _age = "25";       // Static for now
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _name = widget.initialName;
    _email = widget.initialEmail;
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        // Update email in Firebase Auth
        if (_email != user.email) {
          await user.updateEmail(_email);
        }

        // Update name and email in Firestore
        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
          'name': _name,
          'email': _email,
          // // TODO: Link height, weight, and age fields here once Firestore logic is ready.
          // 'height': _height,
          // 'weight': _weight,
          // 'age': _age,
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully')),
        );

        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to update: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Personal Info'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildEditableField(
                label: 'Name',
                initialValue: _name,
                onSaved: (value) => _name = value ?? '',
              ),
              const SizedBox(height: 16),
              _buildEditableField(
                label: 'Email',
                initialValue: _email,
                onSaved: (value) => _email = value ?? '',
              ),
              // const SizedBox(height: 16),
              // _buildStaticField(label: 'Height', value: _height),
              // const SizedBox(height: 16),
              // _buildStaticField(label: 'Weight', value: _weight),
              // const SizedBox(height: 16),
              // _buildStaticField(label: 'Age', value: _age),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _saveChanges,
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TextField with a pencil icon for editable fields
  Widget _buildEditableField({
    required String label,
    required String initialValue,
    required Function(String?) onSaved,
  }) {
    return TextFormField(
      initialValue: initialValue,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: const Icon(Icons.edit, color: Colors.green),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: (value) => value == null || value.isEmpty
          ? 'Please enter your $label'
          : null,
      onSaved: onSaved,
    );
  }

  // Static fields for Height, Weight, and Age with no edit options for now
  Widget _buildStaticField({required String label, required String value}) {
    return TextFormField(
      initialValue: value,
      enabled: false,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: const Icon(Icons.lock, color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
