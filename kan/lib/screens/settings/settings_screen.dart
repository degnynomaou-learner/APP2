import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../providers/app_provider.dart';
import '../auth/auth_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _keyCtrl = TextEditingController();
  bool _obscure = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _keyCtrl.text = context.read<AppProvider>().apiKey;
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveKey() async {
    setState(() => _saving = true);
    await context.read<AppProvider>().setApiKey(_keyCtrl.text.trim());
    setState(() => _saving = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Clé API sauvegardée ✓'),
          backgroundColor: AppTheme.success,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _confirmResetProgress() async {
    final confirmed = await _showConfirm(
      title: 'Réinitialiser la progression ?',
      body: 'Votre XP, niveaux et résultats de quiz seront effacés. '
          'Votre compte reste actif.',
      confirmLabel: 'Réinitialiser',
      confirmColor: AppTheme.error,
    );
    if (confirmed && mounted) {
      await context.read<AppProvider>().resetProgress();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Progression réinitialisée'), backgroundColor: AppTheme.error),
        );
      }
    }
  }

  Future<void> _confirmClearChat() async {
    final confirmed = await _showConfirm(
      title: "Effacer l'historique ?",
      body: 'Tous les messages du chatbot seront supprimés.',
      confirmLabel: 'Effacer',
      confirmColor: AppTheme.secondary,
    );
    if (confirmed && mounted) {
      await context.read<AppProvider>().clearChatHistory();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Historique effacé'), backgroundColor: AppTheme.secondary),
        );
      }
    }
  }

  Future<void> _confirmLogout() async {
    final confirmed = await _showConfirm(
      title: 'Se déconnecter ?',
      body: 'Votre progression est sauvegardée. '
          'Vous pourrez vous reconnecter à tout moment.',
      confirmLabel: 'Se déconnecter',
      confirmColor: AppTheme.primary,
    );
    if (confirmed && mounted) {
      await context.read<AppProvider>().logout();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const AuthScreen()),
          (_) => false,
        );
      }
    }
  }

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await _showConfirm(
      title: 'Supprimer le compte ?',
      body: 'Toutes vos données (progression, historique, paramètres) '
          'seront définitivement supprimées. Cette action est irréversible.',
      confirmLabel: 'Supprimer définitivement',
      confirmColor: AppTheme.error,
    );
    if (confirmed && mounted) {
      await context.read<AppProvider>().deleteAccount();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const AuthScreen()),
          (_) => false,
        );
      }
    }
  }

  Future<bool> _showConfirm({
    required String title,
    required String body,
    required String confirmLabel,
    required Color confirmColor,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: confirmColor),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final user = provider.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // ── Profil utilisateur ─────────────────────────────────────────
          if (user != null)
            _Section(
              title: 'Mon compte',
              icon: Icons.account_circle_rounded,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: AppTheme.primary.withValues(alpha: 0.15),
                      child: Text(
                        user.username[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.username,
                            style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark)),
                        if (user.email.isNotEmpty)
                          Text(user.email,
                              style: const TextStyle(color: AppTheme.textMedium, fontSize: 13)),
                        Text(
                          'Membre depuis ${_formatDate(user.createdAt)}',
                          style: const TextStyle(color: AppTheme.textLight, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _StatChip(
                        label: 'Niveau',
                        value: '${provider.progress.level}',
                        icon: Icons.military_tech_rounded,
                        color: AppTheme.xpColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatChip(
                        label: 'XP',
                        value: '${provider.progress.xp}',
                        icon: Icons.star_rounded,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatChip(
                        label: 'Série',
                        value: '${provider.progress.streak}j',
                        icon: Icons.local_fire_department_rounded,
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          const SizedBox(height: 16),

          // ── Claude API ─────────────────────────────────────────────────
          _Section(
            title: 'Assistant IA',
            icon: Icons.smart_toy_rounded,
            children: [
              _StatusRow(
                label: 'Statut API',
                status: provider.apiKey.isNotEmpty ? 'Connecté ✓' : 'Non configuré',
                color: provider.apiKey.isNotEmpty ? AppTheme.success : AppTheme.textLight,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _keyCtrl,
                obscureText: _obscure,
                decoration: InputDecoration(
                  labelText: 'Clé API Anthropic',
                  hintText: 'sk-ant-...',
                  helperText: 'Obtenez votre clé sur console.anthropic.com',
                  helperMaxLines: 2,
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  suffixIcon: IconButton(
                    icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saving ? null : _saveKey,
                  icon: _saving
                      ? const SizedBox(
                          width: 16, height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.save_rounded),
                  label: Text(_saving ? 'Sauvegarde...' : 'Sauvegarder la clé'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ── Données ────────────────────────────────────────────────────
          _Section(
            title: 'Données',
            icon: Icons.storage_rounded,
            children: [
              _ActionTile(
                icon: Icons.delete_sweep_rounded,
                label: "Effacer l'historique du chatbot",
                color: AppTheme.secondary,
                onTap: _confirmClearChat,
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.restart_alt_rounded,
                label: 'Réinitialiser ma progression',
                subtitle: 'Repart à zéro (compte conservé)',
                color: AppTheme.error,
                onTap: _confirmResetProgress,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ── Compte ─────────────────────────────────────────────────────
          _Section(
            title: 'Compte',
            icon: Icons.manage_accounts_rounded,
            children: [
              _ActionTile(
                icon: Icons.logout_rounded,
                label: 'Se déconnecter',
                subtitle: 'Votre progression est sauvegardée',
                color: AppTheme.primary,
                onTap: _confirmLogout,
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.delete_forever_rounded,
                label: 'Supprimer mon compte',
                subtitle: 'Action irréversible',
                color: AppTheme.error,
                onTap: _confirmDeleteAccount,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ── À propos ───────────────────────────────────────────────────
          _Section(
            title: 'À propos',
            icon: Icons.info_outline_rounded,
            children: [
              _InfoTile(label: 'Version', value: '1.0.0'),
              const Divider(height: 1),
              _InfoTile(label: 'Langue cible', value: 'Baoulé (Côte d\'Ivoire)'),
              const Divider(height: 1),
              _InfoTile(label: 'Dictionnaire', value: '90+ mots'),
              const Divider(height: 1),
              _InfoTile(label: 'Propulsé par', value: 'Claude (Anthropic)'),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

// ─── Widgets utilitaires ──────────────────────────────────────────────────────

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  const _Section({required this.title, required this.icon, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(icon, color: AppTheme.primary, size: 20),
              const SizedBox(width: 8),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            ]),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _StatChip({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15)),
        Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 11)),
      ]),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final String label;
  final String status;
  final Color color;
  const _StatusRow({required this.label, required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppTheme.textMedium)),
        Text(status, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Color color;
  final VoidCallback onTap;
  const _ActionTile({
    required this.icon,
    required this.label,
    this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null
          ? Text(subtitle!, style: const TextStyle(color: AppTheme.textLight, fontSize: 12))
          : null,
      trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textLight),
      onTap: onTap,
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textMedium)),
          Text(value, style: const TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
