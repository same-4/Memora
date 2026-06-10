import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../widgets/custom_bottom_nav.dart';
import '../providers/memory_provider.dart';
import '../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
final memories =
    Provider.of<MemoryProvider>(context)
        .memories;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F0),
      bottomNavigationBar:
          const CustomBottomNav(currentIndex: 4),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 10),

              const Text(
                "Profile",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              const CircleAvatar(
                radius: 45,
                backgroundColor: Color(0xFF556246),
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 45,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                user?.displayName ?? "Memora User",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                user?.email ?? "No Email",
                style: TextStyle(
                  color: Colors.grey.shade700,
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    child: _statCard(
                      memories.length.toString(),
                      "Memories",
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _statCard(
                      "—",
                      "Places",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              _storageCard(),

              const SizedBox(height: 25),

              _settingTile(Icons.backup, "Backup & Restore"),
              _settingTile(Icons.cloud_sync, "Cloud Sync"),
              _settingTile(Icons.workspace_premium, "Subscription"),
              _settingTile(Icons.lock, "Privacy & Security"),
              _settingTile(Icons.help_outline, "Help & Support"),
              _settingTile(Icons.info_outline, "About Memora"),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () async {
                    await Provider.of<AppAuthProvider>(
                      context,
                      listen: false,
                    ).logout();

                    if (context.mounted) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        "/login",
                        (route) => false,
                      );
                    }
                  },
                  child: const Text("Logout"),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _statCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(label),
        ],
      ),
    );
  }

  static Widget _settingTile(IconData icon, String title) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF556246)),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  static Widget _storageCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Storage Used",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.48,
              minHeight: 12,
              backgroundColor: Colors.grey.shade300,
              valueColor: const AlwaysStoppedAnimation(
                Color(0xFF556246),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text("4.8 GB of 10 GB used"),
        ],
      ),
    );
  }
}