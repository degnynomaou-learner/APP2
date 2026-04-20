import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../providers/app_provider.dart';
import '../main_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with SingleTickerProviderStateMixin {
  late final TabController _tab;
  bool _loading = false;
  String? _error;

  // Login fields
  final _loginUser = TextEditingController();
  final _loginPass = TextEditingController();
  bool _loginPassHide = true;

  // Register fields
  final _regUser = TextEditingController();
  final _regEmail = TextEditingController();
  final _regPass = TextEditingController();
  final _regPass2 = TextEditingController();
  bool _regPassHide = true;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() => _error = null));
  }

  @override
  void dispose() {
    _tab.dispose();
    _loginUser.dispose();
    _loginPass.dispose();
    _regUser.dispose();
    _regEmail.dispose();
    _regPass.dispose();
    _regPass2.dispose();
    super.dispose();
  }

  Future<void> _doLogin() async {
    setState(() { _loading = true; _error = null; });
    try {
      await context.read<AppProvider>().login(_loginUser.text, _loginPass.text);
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _doRegister() async {
    if (_regPass.text != _regPass2.text) {
      setState(() => _error = 'Les mots de passe ne correspondent pas.');
      return;
    }
    setState(() { _loading = true; _error = null; });
    try {
      await context.read<AppProvider>().register(
        _regUser.text, _regEmail.text, _regPass.text,
      );
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A2942), Color(0xFF2D6A4F)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Column(
                children: [
                  // Logo + titre
                  const Text('🌍', style: TextStyle(fontSize: 64))
                      .animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                  const SizedBox(height: 12),
                  const Text(
                    'KAN',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                    ),
                  ).animate().fadeIn(delay: 200.ms),
                  const Text(
                    'Apprenez le Baoulé',
                    style: TextStyle(color: Colors.white60, fontSize: 14, letterSpacing: 1),
                  ).animate().fadeIn(delay: 300.ms),
                  const SizedBox(height: 36),

                  // Carte principale
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Onglets
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TabBar(
                              controller: _tab,
                              indicator: BoxDecoration(
                                color: AppTheme.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              indicatorSize: TabBarIndicatorSize.tab,
                              labelColor: Colors.white,
                              unselectedLabelColor: AppTheme.textMedium,
                              dividerColor: Colors.transparent,
                              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              tabs: const [
                                Tab(text: 'Connexion'),
                                Tab(text: 'Créer un compte'),
                              ],
                            ),
                          ),
                        ),

                        // Erreur
                        if (_error != null)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: AppTheme.error.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppTheme.error.withValues(alpha: 0.3)),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.error_outline_rounded, color: AppTheme.error, size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(_error!,
                                        style: TextStyle(color: AppTheme.error, fontSize: 13)),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        // Formulaires
                        SizedBox(
                          height: _tab.index == 0 ? 240 : 380,
                          child: TabBarView(
                            controller: _tab,
                            children: [
                              _LoginForm(
                                userCtrl: _loginUser,
                                passCtrl: _loginPass,
                                passHide: _loginPassHide,
                                onTogglePass: () => setState(() => _loginPassHide = !_loginPassHide),
                                onSubmit: _loading ? null : _doLogin,
                                loading: _loading,
                              ),
                              _RegisterForm(
                                userCtrl: _regUser,
                                emailCtrl: _regEmail,
                                passCtrl: _regPass,
                                pass2Ctrl: _regPass2,
                                passHide: _regPassHide,
                                onTogglePass: () => setState(() => _regPassHide = !_regPassHide),
                                onSubmit: _loading ? null : _doRegister,
                                loading: _loading,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0),

                  const SizedBox(height: 24),
                  const Text(
                    'Votre progression est sauvegardée\npour chaque compte.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Formulaire Connexion ─────────────────────────────────────────────────────

class _LoginForm extends StatelessWidget {
  final TextEditingController userCtrl;
  final TextEditingController passCtrl;
  final bool passHide;
  final VoidCallback onTogglePass;
  final VoidCallback? onSubmit;
  final bool loading;

  const _LoginForm({
    required this.userCtrl,
    required this.passCtrl,
    required this.passHide,
    required this.onTogglePass,
    required this.onSubmit,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: Column(
        children: [
          _Field(
            ctrl: userCtrl,
            label: "Nom d'utilisateur",
            icon: Icons.person_outline_rounded,
            onSubmitted: (_) {},
          ),
          const SizedBox(height: 14),
          _Field(
            ctrl: passCtrl,
            label: 'Mot de passe',
            icon: Icons.lock_outline_rounded,
            obscure: passHide,
            suffixIcon: IconButton(
              icon: Icon(passHide ? Icons.visibility_off : Icons.visibility, size: 20),
              onPressed: onTogglePass,
            ),
            onSubmitted: (_) => onSubmit?.call(),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSubmit,
              child: loading
                  ? const SizedBox(width: 20, height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Se connecter', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Formulaire Inscription ───────────────────────────────────────────────────

class _RegisterForm extends StatelessWidget {
  final TextEditingController userCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final TextEditingController pass2Ctrl;
  final bool passHide;
  final VoidCallback onTogglePass;
  final VoidCallback? onSubmit;
  final bool loading;

  const _RegisterForm({
    required this.userCtrl,
    required this.emailCtrl,
    required this.passCtrl,
    required this.pass2Ctrl,
    required this.passHide,
    required this.onTogglePass,
    required this.onSubmit,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: Column(
        children: [
          _Field(
            ctrl: userCtrl,
            label: "Nom d'utilisateur",
            icon: Icons.person_outline_rounded,
            onSubmitted: (_) {},
          ),
          const SizedBox(height: 12),
          _Field(
            ctrl: emailCtrl,
            label: 'Email (optionnel)',
            icon: Icons.email_outlined,
            keyboard: TextInputType.emailAddress,
            onSubmitted: (_) {},
          ),
          const SizedBox(height: 12),
          _Field(
            ctrl: passCtrl,
            label: 'Mot de passe',
            icon: Icons.lock_outline_rounded,
            obscure: passHide,
            suffixIcon: IconButton(
              icon: Icon(passHide ? Icons.visibility_off : Icons.visibility, size: 20),
              onPressed: onTogglePass,
            ),
            onSubmitted: (_) {},
          ),
          const SizedBox(height: 12),
          _Field(
            ctrl: pass2Ctrl,
            label: 'Confirmer le mot de passe',
            icon: Icons.lock_outline_rounded,
            obscure: passHide,
            onSubmitted: (_) => onSubmit?.call(),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSubmit,
              child: loading
                  ? const SizedBox(width: 20, height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Créer mon compte', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// ─── Champ réutilisable ───────────────────────────────────────────────────────

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final IconData icon;
  final bool obscure;
  final Widget? suffixIcon;
  final TextInputType? keyboard;
  final ValueChanged<String> onSubmitted;

  const _Field({
    required this.ctrl,
    required this.label,
    required this.icon,
    this.obscure = false,
    this.suffixIcon,
    this.keyboard,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      keyboardType: keyboard,
      textInputAction: TextInputAction.next,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20, color: AppTheme.textMedium),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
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
