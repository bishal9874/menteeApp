import 'package:flutter/material.dart';
import 'package:mentorapp/models/problems.dart';
import 'package:mentorapp/screens/login.dart';
import 'package:mentorapp/services/api_services.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});
  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  late Future<List<Problem>> _problems;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _refresh() {
    setState(() {
      _problems = ApiService.getMyProblems();
    });
  }

  void _showAddDialog() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final subjCtrl = TextEditingController();
    final catCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Submit Problem"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(hintText: "Title"),
            ),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(hintText: "Description"),
            ),
            TextField(
              controller: subjCtrl,
              decoration: const InputDecoration(hintText: "Subject"),
            ),
            TextField(
              controller: catCtrl,
              decoration: const InputDecoration(hintText: "Category"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await ApiService.submitProblem(
                titleCtrl.text,
                descCtrl.text,
                subjCtrl.text,
                catCtrl.text,
              );
              Navigator.pop(ctx);
              _refresh();
            },
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Problem>>(
        future: _problems,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(child: Text("Error: ${snapshot.error}"));
          final data = snapshot.data!;
          if (data.isEmpty)
            return const Center(child: Text("No problems submitted yet."));

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final problem = data[index];
              return Card(
                color: problem.status == 'resolved'
                    ? Colors.green[100]
                    : Colors.orange[100],
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(problem.title),
                  subtitle: Text("${problem.subject} - ${problem.status}"),
                  trailing: problem.status == 'resolved'
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.access_time, color: Colors.orange),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
