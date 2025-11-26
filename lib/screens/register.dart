import 'package:flutter/material.dart';
import 'package:mentorapp/services/api_services.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String _role = 'student';
  final _idController = TextEditingController(); // Roll No or Faculty ID
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _deptController = TextEditingController();
  final _batchController = TextEditingController(); // Only for student

  void _register() async {
    try {
      if (_role == 'student') {
        await ApiService.registerStudent({
          "roll_no": _idController.text,
          "name": _nameController.text,
          "email": _emailController.text,
          "password": _passController.text,
          "department": _deptController.text,
          "batch": _batchController.text,
        });
      } else {
        await ApiService.registerFaculty({
          "faculty_id": _idController.text,
          "name": _nameController.text,
          "email": _emailController.text,
          "password": _passController.text,
          "department": _deptController.text,
        });
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration Success! Please Login.')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register as $_role')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    title: const Text("Student"),
                    value: "student",
                    groupValue: _role,
                    onChanged: (v) => setState(() => _role = v!),
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    title: const Text("Faculty"),
                    value: "faculty",
                    groupValue: _role,
                    onChanged: (v) => setState(() => _role = v!),
                  ),
                ),
              ],
            ),
            TextField(
              controller: _idController,
              decoration: InputDecoration(
                labelText: _role == 'student' ? 'Roll Number' : 'Faculty ID',
              ),
            ),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: _passController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            TextField(
              controller: _deptController,
              decoration: const InputDecoration(labelText: 'Department'),
            ),
            if (_role == 'student')
              TextField(
                controller: _batchController,
                decoration: const InputDecoration(
                  labelText: 'Batch (e.g., 2025)',
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _register, child: const Text('Sign Up')),
          ],
        ),
      ),
    );
  }
}
