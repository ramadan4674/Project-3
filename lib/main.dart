import 'package:flutter/material.dart';

import 'users.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'People',
      home: HomePage(),
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<User> users = [];
  String message = '';

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    try {
      final result = await fetchUsers();
      if (!mounted) return;
      setState(() {
        users = result;
        if (users.isEmpty) message = 'No people found.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        message = 'Could not load people. Check your connection.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16489A),
        foregroundColor: Colors.white,
        title: const Text('People directory'),
        leading: const Icon(Icons.people_outline),
      ),
      body: SafeArea(child: buildContent()),
    );
  }

  Widget buildContent() {
    if (message.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            TextButton(
              onPressed: () {
                setState(() => message = '');
                loadUsers();
              },
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }

    if (users.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return Card(
          elevation: 0,
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFE2EDFF),
              foregroundColor: const Color(0xFF16489A),
              child: Text(user.name.isEmpty ? '?' : user.name[0]),
            ),
            title: Text(
              user.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(user.email),
          ),
        );
      },
    );
  }
}
