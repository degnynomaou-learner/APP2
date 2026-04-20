import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../models/user_model.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../auth/auth_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final user = provider.currentUser;
    final progress = provider.progress;

    if (user == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person_off_rounded, size: 64, color: AppTheme.textLight),
              const SizedBox(height: 16),
              const Text('Non connecté',
                  style: TextStyle(fontSize: 18, color: AppTheme.textDark, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const AuthScreen()),
                  (_) => false,
                ),
                child: const Text('Se connecter'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _ProfileHeader(user: user, progress: progress),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 16),
                _StatsCard(progress: progress),
                const SizedBox(height: 16),
                _AchievementsCard(progress: progress),
                const SizedBox(height: 16),
                _SettingsCard(provider: provider),
                const SizedBox(height: 16),
                _DangerCard(provider: provider),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Header avec gradient ─────────────────────────────────────────────────────

class _ProfileHeader extends StatelessWidget {
  final AppUser user;
  final UserProgress progress;
  const _ProfileHeader({required this.user, required this.progress});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      backgroundColor: AppTheme.primary,
      title: const Text('Mon Profil', style: TextStyle(color: Colors.white)),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_rounded, color: Colors.white),
          onPressed: () => _showEditSheet(context),
          tooltip: 'Modifier le profil',
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A2942), AppTheme.primary],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 48),
                CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  child: Text(
                    user.username[0].toUpperCase(),
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  user.username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (user.email.isNotEmpty)
                  Text(
                    user.email,
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13),
                  ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.xpColor.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Niveau ${progress.level}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEditSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<AppProvider>(),
        child: const _EditProfileSheet(),
      ),
    );
  }
}

// ─── Stats ────────────────────────────────────────────────────────────────────

class _StatsCard extends StatelessWidget {
  final UserProgress progress;
  const _StatsCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final xpNeeded = progress.level * 100;
    final xpRatio = (progress.xp / xpNeeded).clamp(0.0, 1.0);
    final accuracy = progress.totalQuizzes == 0
        ? 0
        : (progress.correctAnswers * 100 / progress.totalQuizzes).round();

    return _Card(
      title: 'Statistiques',
      icon: Icons.bar_chart_rounded,
      child: Column(
        children: [
          // XP bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('XP : ${progress.xp} / $xpNeeded',
                  style: const TextStyle(color: AppTheme.textMedium, fontSize: 13)),
              Text('Niv. ${progress.level}',
                  style: const TextStyle(
                      color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: xpRatio,
              minHeight: 10,
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  icon: Icons.local_fire_department_rounded,
                  color: Colors.deepOrange,
                  label: 'Série',
                  value: '${progress.streak} j',
                ),
              ),
              Expanded(
                child: _StatTile(
                  icon: Icons.quiz_rounded,
                  color: AppTheme.secondary,
                  label: 'Quiz',
                  value: '${progress.totalQuizzes}',
                ),
              ),
              Expanded(
                child: _StatTile(
                  icon: Icons.check_circle_rounded,
                  color: AppTheme.success,
                  label: 'Précision',
                  value: '$accuracy%',
                ),
              ),
              Expanded(
                child: _StatTile(
                  icon: Icons.school_rounded,
                  color: AppTheme.xpColor,
                  label: 'Leçons',
                  value: '${progress.completedLessons.length}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;
  const _StatTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Icon(icon, color: color, size: 22),
      const SizedBox(height: 4),
      Text(value,
          style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15)),
      Text(label,
          style: const TextStyle(color: AppTheme.textLight, fontSize: 11)),
    ]);
  }
}

// ─── Succès ───────────────────────────────────────────────────────────────────

class _AchievementsCard extends StatelessWidget {
  final UserProgress progress;
  const _AchievementsCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final badges = [
      _Badge('🌱', 'Premier pas', 'Compléter une leçon',
          progress.completedLessons.isNotEmpty),
      _Badge('🧠', 'Quiz maître', 'Compléter 5 quiz',
          progress.totalQuizzes >= 5),
      _Badge('🔥', 'Série de feu', '3 jours de suite',
          progress.streak >= 3),
      _Badge('⭐', 'Étoile montante', 'Atteindre le niveau 3',
          progress.level >= 3),
      _Badge('💎', 'Persévérant', 'Atteindre 500 XP total',
          progress.xp >= 500),
      _Badge('🏆', 'Champion', 'Atteindre le niveau 5',
          progress.level >= 5),
    ];

    return _Card(
      title: 'Succès',
      icon: Icons.emoji_events_rounded,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: badges.map((b) => _BadgeChip(badge: b)).toList(),
      ),
    );
  }
}

class _Badge {
  final String emoji;
  final String title;
  final String desc;
  final bool earned;
  const _Badge(this.emoji, this.title, this.desc, this.earned);
}

class _BadgeChip extends StatelessWidget {
  final _Badge badge;
  const _BadgeChip({required this.badge});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: badge.desc,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: badge.earned
              ? AppTheme.primary.withValues(alpha: 0.12)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: badge.earned
                ? AppTheme.primary.withValues(alpha: 0.4)
                : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              badge.earned ? badge.emoji : '🔒',
              style: TextStyle(
                fontSize: 16,
                color: badge.earned ? null : Colors.grey,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              badge.title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: badge.earned ? AppTheme.textDark : AppTheme.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Paramètres (clé API) ─────────────────────────────────────────────────────

class _SettingsCard extends StatefulWidget {
  final AppProvider provider;
  const _SettingsCard({required this.provider});

  @override
  State<_SettingsCard> createState() => _SettingsCardState();
}

class _SettingsCardState extends State<_SettingsCard> {
  late final TextEditingController _keyCtrl;
  bool _obscure = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _keyCtrl = TextEditingController(text: widget.provider.apiKey);
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveKey() async {
    setState(() => _saving = true);
    await widget.provider.setApiKey(_keyCtrl.text.trim());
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

  @override
  Widget build(BuildContext context) {
    final connected = widget.provider.apiKey.isNotEmpty;
    return _Card(
      title: 'Assistant IA',
      icon: Icons.smart_toy_rounded,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Statut API',
                  style: TextStyle(color: AppTheme.textMedium)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: connected
                      ? AppTheme.success.withValues(alpha: 0.12)
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  connected ? 'Connecté ✓' : 'Non configuré',
                  style: TextStyle(
                    color: connected ? AppTheme.success : AppTheme.textLight,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _keyCtrl,
            obscureText: _obscure,
            decoration: InputDecoration(
              labelText: 'Clé API Anthropic',
              hintText: 'sk-ant-...',
              helperText: 'Obtenez votre clé sur console.anthropic.com',
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              suffixIcon: IconButton(
                icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _saving ? null : _saveKey,
              icon: _saving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.save_rounded),
              label: Text(_saving ? 'Sauvegarde...' : 'Sauvegarder la clé'),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Zone danger ──────────────────────────────────────────────────────────────

class _DangerCard extends StatelessWidget {
  final AppProvider provider;
  const _DangerCard({required this.provider});

  Future<bool> _confirm(BuildContext context,
      {required String title,
      required String body,
      required String confirmLabel,
      required Color confirmColor}) async {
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

  Future<void> _resetProgress(BuildContext context) async {
    final ok = await _confirm(context,
        title: 'Réinitialiser la progression ?',
        body: 'Votre XP, niveaux et résultats de quiz seront effacés. Votre compte reste actif.',
        confirmLabel: 'Réinitialiser',
        confirmColor: AppTheme.error);
    if (ok && context.mounted) {
      await provider.resetProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Progression réinitialisée'),
              backgroundColor: AppTheme.error),
        );
      }
    }
  }

  Future<void> _clearChat(BuildContext context) async {
    final ok = await _confirm(context,
        title: "Effacer l'historique ?",
        body: 'Tous les messages du chatbot seront supprimés.',
        confirmLabel: 'Effacer',
        confirmColor: AppTheme.secondary);
    if (ok && context.mounted) {
      await provider.clearChatHistory();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Historique effacé'),
              backgroundColor: AppTheme.secondary),
        );
      }
    }
  }

  Future<void> _logout(BuildContext context) async {
    final ok = await _confirm(context,
        title: 'Se déconnecter ?',
        body: 'Votre progression est sauvegardée. Vous pourrez vous reconnecter à tout moment.',
        confirmLabel: 'Se déconnecter',
        confirmColor: AppTheme.primary);
    if (ok && context.mounted) {
      await provider.logout();
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const AuthScreen()),
          (_) => false,
        );
      }
    }
  }

  Future<void> _deleteAccount(BuildContext context) async {
    final ok = await _confirm(context,
        title: 'Supprimer le compte ?',
        body: 'Toutes vos données seront définitivement supprimées. Cette action est irréversible.',
        confirmLabel: 'Supprimer définitivement',
        confirmColor: AppTheme.error);
    if (ok && context.mounted) {
      await provider.deleteAccount();
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const AuthScreen()),
          (_) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return _Card(
      title: 'Gestion du compte',
      icon: Icons.manage_accounts_rounded,
      child: Column(
        children: [
          _ActionRow(
            icon: Icons.delete_sweep_rounded,
            label: "Effacer l'historique du chatbot",
            color: AppTheme.secondary,
            onTap: () => _clearChat(context),
          ),
          const Divider(height: 1),
          _ActionRow(
            icon: Icons.restart_alt_rounded,
            label: 'Réinitialiser ma progression',
            subtitle: 'Repart à zéro (compte conservé)',
            color: AppTheme.error,
            onTap: () => _resetProgress(context),
          ),
          const Divider(height: 1),
          _ActionRow(
            icon: Icons.logout_rounded,
            label: 'Se déconnecter',
            subtitle: 'Votre progression est sauvegardée',
            color: AppTheme.primary,
            onTap: () => _logout(context),
          ),
          const Divider(height: 1),
          _ActionRow(
            icon: Icons.delete_forever_rounded,
            label: 'Supprimer mon compte',
            subtitle: 'Action irréversible',
            color: AppTheme.error,
            onTap: () => _deleteAccount(context),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Color color;
  final VoidCallback onTap;
  const _ActionRow({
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

// ─── Modifier le profil (bottom sheet) ───────────────────────────────────────

class _EditProfileSheet extends StatefulWidget {
  const _EditProfileSheet();

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late final TextEditingController _usernameCtrl;
  late final TextEditingController _emailCtrl;
  final _currentPassCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  bool _showPasswordSection = false;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final user = context.read<AppProvider>().currentUser!;
    _usernameCtrl = TextEditingController(text: user.username);
    _emailCtrl = TextEditingController(text: user.email);
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _currentPassCtrl.dispose();
    _newPassCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() { _saving = true; _error = null; });
    final provider = context.read<AppProvider>();
    final user = provider.currentUser!;

    final newUsername = _usernameCtrl.text.trim();
    final newEmail = _emailCtrl.text.trim();
    final currentPass = _currentPassCtrl.text;
    final newPass = _newPassCtrl.text;
    final confirmPass = _confirmPassCtrl.text;

    if (newPass.isNotEmpty && newPass != confirmPass) {
      setState(() { _error = 'Les nouveaux mots de passe ne correspondent pas.'; _saving = false; });
      return;
    }
    if (newPass.isNotEmpty && newPass.length < 6) {
      setState(() { _error = 'Le nouveau mot de passe doit faire au moins 6 caractères.'; _saving = false; });
      return;
    }

    final usernameChanged = newUsername != user.username;
    final passwordChanged = newPass.isNotEmpty;

    try {
      await provider.updateProfile(
        newUsername: usernameChanged ? newUsername : null,
        newEmail: newEmail != user.email ? newEmail : null,
        currentPassword: (usernameChanged || passwordChanged) ? currentPass : null,
        newPassword: passwordChanged ? newPass : null,
      );
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profil mis à jour ✓'),
            backgroundColor: AppTheme.success,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Modifier le profil',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 20),

            // Error banner
            if (_error != null)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.error.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppTheme.error.withValues(alpha: 0.3)),
                ),
                child: Row(children: [
                  Icon(Icons.error_outline_rounded, color: AppTheme.error, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                      child: Text(_error!,
                          style: TextStyle(color: AppTheme.error, fontSize: 13))),
                ]),
              ),

            _EditField(ctrl: _usernameCtrl, label: "Nom d'utilisateur", icon: Icons.person_outline_rounded),
            const SizedBox(height: 12),
            _EditField(ctrl: _emailCtrl, label: 'Email', icon: Icons.email_outlined, keyboard: TextInputType.emailAddress),
            const SizedBox(height: 16),

            // Toggle password section
            TextButton.icon(
              icon: Icon(_showPasswordSection ? Icons.expand_less : Icons.expand_more),
              label: const Text('Changer le mot de passe'),
              onPressed: () => setState(() => _showPasswordSection = !_showPasswordSection),
            ),

            if (_showPasswordSection) ...[
              const SizedBox(height: 8),
              _EditField(
                ctrl: _currentPassCtrl,
                label: 'Mot de passe actuel',
                icon: Icons.lock_outline_rounded,
                obscure: true,
              ),
              const SizedBox(height: 12),
              _EditField(
                ctrl: _newPassCtrl,
                label: 'Nouveau mot de passe',
                icon: Icons.lock_rounded,
                obscure: true,
              ),
              const SizedBox(height: 12),
              _EditField(
                ctrl: _confirmPassCtrl,
                label: 'Confirmer le nouveau mot de passe',
                icon: Icons.lock_rounded,
                obscure: true,
              ),
            ] else ...[
              const SizedBox(height: 4),
              const Text(
                'Requis si vous changez le nom d\'utilisateur ou le mot de passe.',
                style: TextStyle(color: AppTheme.textLight, fontSize: 12),
              ),
              const SizedBox(height: 8),
              _EditField(
                ctrl: _currentPassCtrl,
                label: 'Mot de passe actuel',
                icon: Icons.lock_outline_rounded,
                obscure: true,
              ),
            ],

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Text('Enregistrer',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final IconData icon;
  final bool obscure;
  final TextInputType? keyboard;
  const _EditField({
    required this.ctrl,
    required this.label,
    required this.icon,
    this.obscure = false,
    this.keyboard,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20, color: AppTheme.textMedium),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
        ),
      ),
    );
  }
}

// ─── Card utilitaire ──────────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  const _Card({required this.title, required this.icon, required this.child});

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
            child,
          ],
        ),
      ),
    );
  }
}
