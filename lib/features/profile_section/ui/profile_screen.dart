import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../dark_mode_theme/cubit/theme_cubit.dart';

import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../../auth/ui/auth_gate.dart';
import '../../daily_quote/data/daily_quote_repo.dart';
import '../../daily_quote/data/daily_quote_service.dart';
import '../../quotes/homepage.dart';


import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = "User";
  String email = "";
  String? avatarUrl;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    try {
      final user = Supabase.instance.client.auth.currentUser;
      final prefs = await SharedPreferences.getInstance();

      // 1️⃣ Load cached data first (fast UI)
      userName = prefs.getString("name") ?? "User";
      email = prefs.getString("email") ?? "";

      // 2️⃣ Fetch from Supabase (source of truth)
      if (user != null) {
        final profile = await Supabase.instance.client
            .from('profiles')
            .select()
            .eq('id', user.id)
            .single();

        userName = profile['name'] ?? userName;
        avatarUrl = profile['avatar_url'];

        // Cache latest
        await prefs.setString("name", userName);
      }
    } catch (_) {
      // Silent fallback to cached data
    }

    setState(() => isLoading = false);
  }

  void _logout() {
    context.read<AuthBloc>().add(LogoutRequested());
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => AuthView()),

    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().state;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),

              /// Avatar
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.white10,
                backgroundImage:
                avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                child: avatarUrl == null
                    ? const Icon(Icons.person,
                    size: 50, color: Colors.white)
                    : null,
              ),

              const SizedBox(height: 20),

              /// Name
              Text(
                userName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              /// Email
              Text(
                email,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 40),

              /// Info Card
              SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    
                    children: [
                      _ProfileTile(
                        icon: Icons.favorite,
                        title: "Liked Quotes",
                        onTap: () =>
                        HomePage.tabController.value = 2,
                      ),
                      const Divider(color: Colors.white12),
                  
                      _ProfileTile(
                        icon: Icons.collections,
                        title: "My Collections",
                        onTap: () =>
                        HomePage.tabController.value = 1,
                      ),
                      // _ProfileTile(
                      //   icon: Icons.collections,
                      //   title: "My Collections",
                      //   onTap: () {
                      //     Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage(),));
                      //   }
                      //
                      // ),
                      const Divider(color: Colors.white12),
                  
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.dark_mode_outlined,
                            color: Colors.white),
                        title: const Text("Dark Mode",
                            style: TextStyle(color: Colors.white)),
                        trailing: Switch(
                          value: isDark,
                          onChanged: (_) =>
                              context.read<ThemeCubit>().toggle(),
                        ),
                      ),

                    ],
                  ),
                ),
              ),



              /// Logout
              SizedBox(height: 30,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _logout,
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}


class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const _ProfileTile({
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(color: Colors.white)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}



class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().state;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body:
      ListTile(
        title: const Text("Dark Mode"),
        trailing: Switch(
          value: isDark,
          onChanged: (_) => context.read<ThemeCubit>().toggle(),
        ),
      ),
    );
  }
}
