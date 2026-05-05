import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/auth_provider.dart';

final darkModeProvider = StateProvider<bool>((ref) => false);
final localeProvider = StateProvider<Locale>((ref) => const Locale('fr'));

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const CircleAvatar(radius: 40, backgroundColor: Color(0xFFF48120), child: Icon(Icons.person, size: 40, color: Colors.white)),
                const Gap(16),
                Text(user.firstName ?? '', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
                if (user.lastName != null) Text(user.lastName!, style: TextStyle(fontSize: 16, color: Colors.grey.shade600), textAlign: TextAlign.center),
                const Gap(8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(8)),
                  child: Text(user.role == 'SELLER' ? 'Vendeur' : 'Acheteur', style: const TextStyle(color: Color(0xFFF48120), fontSize: 13, fontWeight: FontWeight.w600)),
                ),
                const Gap(24),
                _InfoTile(icon: Icons.email_outlined, label: 'Email', value: user.email),
                if (user.phone != null) _InfoTile(icon: Icons.phone_outlined, label: 'Telephone', value: user.phone!),
                _InfoTile(icon: Icons.language, label: 'Langue', value: user.locale),
                const Gap(8),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.receipt_long),
                  title: const Text('Mes commandes'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/orders'),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.file_upload),
                  title: const Text('KYC Upload'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/kyc-upload'),
                ),
                const Gap(8),
                if (user.role == 'SELLER') ...[
                  const Gap(16),
                  FilledButton.icon(
                    onPressed: () => context.push('/seller/dashboard'),
                    icon: const Icon(Icons.dashboard),
                    label: const Text('Espace Vendeur'),
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFFF48120), minimumSize: const Size.fromHeight(48)),
                  ),
                  const Gap(8),
                  OutlinedButton.icon(
                    onPressed: () => context.push('/seller/create-deal'),
                    icon: const Icon(Icons.add_circle_outline),
                    label: const Text('Creer un deal'),
                    style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFF48120), minimumSize: const Size.fromHeight(48)),
                  ),
                ],
                const Gap(16),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(Icons.dark_mode),
                  title: const Text('Mode sombre'),
                  value: ref.watch(darkModeProvider),
                  onChanged: (v) => ref.read(darkModeProvider.notifier).state = v,
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.language),
                  title: const Text('Langue'),
                  trailing: DropdownButton<Locale>(
                    value: ref.watch(localeProvider),
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(value: Locale('fr'), child: Text('Francais')),
                      DropdownMenuItem(value: Locale('ar'), child: Text('العربية')),
                      DropdownMenuItem(value: Locale('en'), child: Text('English')),
                    ],
                    onChanged: (v) { if (v != null) ref.read(localeProvider.notifier).state = v; },
                  ),
                ),
                const Gap(32),
                FilledButton.tonalIcon(
                  onPressed: () => ref.read(authProvider.notifier).logout(),
                  icon: const Icon(Icons.logout),
                  label: const Text('Deconnexion'),
                  style: FilledButton.styleFrom(backgroundColor: Colors.red.shade50, foregroundColor: Colors.red),
                ),
              ],
            ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey),
      title: Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
      subtitle: Text(value, style: const TextStyle(fontSize: 15)),
    );
  }
}
