import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../config/theme.dart';
import '../../../../core/utils/extensions.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sozlamalar'),
      ),
      body: ListView(
        children: [
          // Profile Section
          if (user != null)
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: Text(
                        user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user.email,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                          if (user.role != null) ...[
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                user.role!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        // TODO: Navigate to edit profile
                      },
                    ),
                  ],
                ),
              ),
            ),

          // Account Section
          const _SectionHeader(title: 'Hisob'),
          _SettingsTile(
            icon: Icons.person,
            title: 'Profil',
            subtitle: 'Shaxsiy ma\'lumotlarni ko\'rish va tahrirlash',
            onTap: () {
              // TODO: Navigate to profile
            },
          ),
          _SettingsTile(
            icon: Icons.lock,
            title: 'Parolni o\'zgartirish',
            subtitle: 'Yangi parol o\'rnatish',
            onTap: () {
              // TODO: Navigate to change password
            },
          ),
          _SettingsTile(
            icon: Icons.fingerprint,
            title: 'Biometrik autentifikatsiya',
            subtitle: 'Barmoq izi yoki yuz tanish',
            trailing: Switch(
              value: false, // TODO: Get from settings
              onChanged: (value) {
                // TODO: Toggle biometric auth
              },
            ),
          ),

          const Divider(height: 1),

          // App Settings Section
          const _SectionHeader(title: 'Ilova sozlamalari'),
          _SettingsTile(
            icon: Icons.notifications,
            title: 'Bildirishnomalar',
            subtitle: 'Push bildirishnomalar sozlamalari',
            trailing: Switch(
              value: true, // TODO: Get from settings
              onChanged: (value) {
                // TODO: Toggle notifications
              },
            ),
          ),
          _SettingsTile(
            icon: Icons.language,
            title: 'Til',
            subtitle: 'O\'zbek',
            onTap: () {
              // TODO: Show language selector
            },
          ),
          _SettingsTile(
            icon: Icons.palette,
            title: 'Mavzu',
            subtitle: 'Yorug\' rejim',
            onTap: () {
              // TODO: Show theme selector
            },
          ),

          const Divider(height: 1),

          // Data Section
          const _SectionHeader(title: 'Ma\'lumotlar'),
          _SettingsTile(
            icon: Icons.cloud_sync,
            title: 'Sinxronizatsiya',
            subtitle: 'Ma\'lumotlarni sinxronizatsiya qilish',
            onTap: () {
              // TODO: Sync data
            },
          ),
          _SettingsTile(
            icon: Icons.delete_sweep,
            title: 'Keshni tozalash',
            subtitle: 'Vaqtinchalik fayllarni o\'chirish',
            onTap: () {
              _showClearCacheDialog(context);
            },
          ),

          const Divider(height: 1),

          // About Section
          const _SectionHeader(title: 'Ilova haqida'),
          _SettingsTile(
            icon: Icons.info,
            title: 'Versiya',
            subtitle: '1.0.0',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.privacy_tip,
            title: 'Maxfiylik siyosati',
            onTap: () {
              // TODO: Show privacy policy
            },
          ),
          _SettingsTile(
            icon: Icons.description,
            title: 'Foydalanish shartlari',
            onTap: () {
              // TODO: Show terms of service
            },
          ),
          _SettingsTile(
            icon: Icons.help,
            title: 'Yordam',
            onTap: () {
              // TODO: Show help
            },
          ),

          const Divider(height: 1),

          // Logout
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () => _showLogoutDialog(context, ref),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
              ),
              icon: const Icon(Icons.logout),
              label: const Text('Chiqish'),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chiqish'),
        content: const Text('Rostdan ham tizimdan chiqmoqchimisiz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Yo\'q'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await ref.read(authStateProvider.notifier).logout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
            ),
            child: const Text('Ha'),
          ),
        ],
      ),
    );
  }

  void _showClearCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keshni tozalash'),
        content: const Text(
          'Vaqtinchalik fayllar o\'chiriladi. Davom etishni xohlaysizmi?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Clear cache
            },
            child: const Text('Tozalash'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: context.textTheme.titleSmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_right) : null),
      onTap: onTap,
    );
  }
}
