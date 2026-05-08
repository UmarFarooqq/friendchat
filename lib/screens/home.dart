import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/custom_button.dart';
import 'login_screen.dart';

/// The landing page shown after a successful login or sign up.  It
/// fetches the current user's profile from Firestore and displays a
/// welcome message.  Users can also sign out from this screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// Retrieves the current user's Firestore document.  Throws an
  /// exception if no user is logged in.
  Future<DocumentSnapshot<Map<String, dynamic>>> _getUserDoc() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('User not logged in');
    }
    return FirebaseFirestore.instance.collection('users').doc(user.uid).get();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        future: _getUserDoc(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text('No user data found.'),
            );
          }
          final data = snapshot.data!.data() ?? {};
          final username = data['username'] ?? 'User';
          final email = data['email'] ?? '';
          final profilePicture = data['profilePicture'] as String?;
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (profilePicture != null && profilePicture.isNotEmpty)
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(profilePicture),
                  )
                else
                  const CircleAvatar(
                    radius: 40,
                    child: Icon(Icons.person),
                  ),
                const SizedBox(height: 16),
                Text(
                  'Welcome, $username!',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
