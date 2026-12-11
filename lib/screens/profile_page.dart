
import 'package:flutter/material.dart';

import '../app/theme_controller.dart';
import '../auth/auth_service.dart';
import '../theme/app_colors.dart';
import '../widgets/app_logo.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthService _authService = AuthService();
  final ThemeController _themeController = ThemeController.instance;

  Map<String, dynamic>? _profile;
  bool _isLoading = true;
  bool _isLoggingOut = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final user = _authService.currentUser;

      if (user == null) {
        if (mounted) {
          setState(() => _isLoading = false);
        }
        return;
      }

      final profile = await _authService.getUserProfile(user.uid);

      if (!mounted) return;

      setState(() {
        _profile = profile;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal memuat profil pengguna.'),
        ),
      );
    }
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text(
          'Apakah kamu yakin ingin keluar dari akun SOUNDSONG?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isLoggingOut = true);

    try {
      await _authService.logout();
    } catch (e) {
      if (!mounted) return;

      setState(() => _isLoggingOut = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal logout. Silakan coba kembali.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;
    final textColor = Theme.of(context).colorScheme.onSurface;

    final name = (_profile?['name'] ??
            user?.displayName ??
            'Pengguna SOUNDSONG')
        .toString();

    final email = (_profile?['email'] ?? user?.email ?? '-').toString();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 32),

            const CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.lime,
              child: Icon(
                Icons.person_rounded,
                size: 55,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 18),

            if (_isLoading)
              const CircularProgressIndicator(
                color: AppColors.lime,
              )
            else ...[
              Text(
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                email,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor.withValues(alpha: 0.6),
                ),
              ),
            ],

            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: AppLogo(fontSize: 22),
            ),

            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Nama pengguna'),
              subtitle: Text(name),
            ),

            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: const Text('Email'),
              subtitle: Text(email),
            ),

            const SizedBox(height: 20),
            const Divider(),

            // PENGATURAN TEMA
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(
                  top: 16,
                  bottom: 8,
                  left: 16,
                ),
                child: Text(
                  'Pengaturan Tampilan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            AnimatedBuilder(
              animation: _themeController,
              builder: (context, child) {
                final isDark = _themeController.isDarkMode;

                return SwitchListTile(
                  secondary: Icon(
                    isDark
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    color: AppColors.lime,
                  ),
                  title: const Text('Dark Mode'),
                  subtitle: Text(
                    isDark
                        ? 'Mode gelap sedang aktif'
                        : 'Mode terang sedang aktif',
                  ),
                  value: isDark,
                  activeTrackColor: AppColors.lime,
                  onChanged: (value) {
                    _themeController.setTheme(
                      value ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: _isLoggingOut ? null : _logout,
                icon: _isLoggingOut
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.logout_rounded),
                label: Text(
                  _isLoggingOut ? 'Logging out...' : 'Logout',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(
                    color: Colors.redAccent,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              'SOUNDSONG • Your Music, Your Moment',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: textColor.withValues(alpha: 0.45),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
