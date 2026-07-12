import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_button_tabbar.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'authentication_model.dart';
export 'authentication_model.dart';

class AuthenticationWidget extends StatefulWidget {
  const AuthenticationWidget({super.key});

  static String routeName = 'Authentication';
  static String routePath = '/authentication';

  @override
  State<AuthenticationWidget> createState() => _AuthenticationWidgetState();
}

class _AuthenticationWidgetState extends State<AuthenticationWidget> with TickerProviderStateMixin {
  late AuthenticationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthenticationModel());

    _model.tabBarController = TabController(vsync: this, length: 2, initialIndex: 0)
      ..addListener(() => safeSetState(() {}));

    _model.textController1 ??= TextEditingController();
    _model.emailAddressCreateTextController ??= TextEditingController();
    _model.passwordCreateTextController ??= TextEditingController();
    _model.passwordConfirmTextController ??= TextEditingController();
    _model.emailAddressTextController ??= TextEditingController();
    _model.passwordTextController ??= TextEditingController();
    _model.teacherValue = false;
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [FlutterFlowTheme.of(context).primaryBackground, FlutterFlowTheme.of(context).secondaryBackground],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    _buildLogo(context),
                    const SizedBox(height: 40),
                    _buildTabs(context),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 500,
                      child: TabBarView(
                        controller: _model.tabBarController,
                        children: [
                          _buildCreateAccount(context),
                          _buildLogin(context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<bool> _checkIfUserDocNeedsSetup() async {
    try {
      final ref = currentUserReference;
      if (ref == null) return true;
      final doc = await ref.get();
      if (!doc.exists) return true;
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return true;
      final hasTeacher = data['Teacher'] != null;
      final hasName = (data['display_name'] as String?)?.isNotEmpty ?? false;
      return !hasTeacher || !hasName;
    } catch (_) {
      return true;
    }
  }

  Widget _buildLogo(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primary,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: FlutterFlowTheme.of(context).primary.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
          ),
          child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 40),
        ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
        const SizedBox(height: 16),
        Text(
          'Insyte',
          style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: FlutterFlowTheme.of(context).primaryText),
        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2, end: 0),
      ],
    );
  }

  Widget _buildTabs(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).alternate,
        borderRadius: BorderRadius.circular(16),
      ),
      child: FlutterFlowButtonTabBar(
        useToggleButtonStyle: true,
        labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
        unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w500, fontSize: 14),
        labelColor: Colors.white,
        unselectedLabelColor: FlutterFlowTheme.of(context).secondaryText,
        backgroundColor: FlutterFlowTheme.of(context).primary,
        unselectedBackgroundColor: Colors.transparent,
        borderRadius: 12,
        tabs: const [Tab(text: 'Sign Up'), Tab(text: 'Log In')],
        controller: _model.tabBarController,
      ),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _buildCreateAccount(BuildContext context) {
    return Column(
      children: [
        _buildTextField(context, _model.textController1!, 'Full Name', Icons.person_outline_rounded),
        const SizedBox(height: 16),
        _buildTextField(context, _model.emailAddressCreateTextController!, 'Email Address', Icons.email_outlined),
        const SizedBox(height: 16),
        _buildTextField(context, _model.passwordCreateTextController!, 'Password', Icons.lock_outline_rounded, isPassword: true, visibility: _model.passwordCreateVisibility, onToggle: () => setState(() => _model.passwordCreateVisibility = !_model.passwordCreateVisibility)),
        const SizedBox(height: 16),
        _buildTextField(context, _model.passwordConfirmTextController!, 'Confirm Password', Icons.lock_clock_outlined, isPassword: true, visibility: _model.passwordConfirmVisibility, onToggle: () => setState(() => _model.passwordConfirmVisibility = !_model.passwordConfirmVisibility)),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Are you a teacher?', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w500)),
            Switch.adaptive(
              value: _model.teacherValue!,
              onChanged: (v) => setState(() => _model.teacherValue = v),
              activeColor: FlutterFlowTheme.of(context).primary,
            ),
          ],
        ),
        const SizedBox(height: 32),
        _buildSubmitButton(context, 'Create Account', () async {
          if (_model.passwordCreateTextController.text != _model.passwordConfirmTextController.text) {
             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Passwords do not match!')));
             return;
          }
          final user = await authManager.createAccountWithEmail(context, _model.emailAddressCreateTextController.text, _model.passwordCreateTextController.text);
          if (user != null) {
            await UsersRecord.collection.doc(user.uid).set(
              createUsersRecordData(
                email: _model.emailAddressCreateTextController.text,
                displayName: _model.textController1.text,
                teacher: _model.teacherValue,
              ),
              SetOptions(merge: true),
            );
            context.goNamedAuth(CommunitiesWidget.routeName, context.mounted);
          }
        }),
      ],
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildLogin(BuildContext context) {
    return Column(
      children: [
        _buildTextField(context, _model.emailAddressTextController!, 'Email Address', Icons.email_outlined),
        const SizedBox(height: 16),
        _buildTextField(context, _model.passwordTextController!, 'Password', Icons.lock_outline_rounded, isPassword: true, visibility: _model.passwordVisibility, onToggle: () => setState(() => _model.passwordVisibility = !_model.passwordVisibility)),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () async {
              final email = _model.emailAddressTextController.text.trim();
              if (email.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter your email address first.')),
                );
                return;
              }
              await authManager.resetPassword(email: email, context: context);
            },
            child: Text('Forgot Password?', style: TextStyle(color: FlutterFlowTheme.of(context).primary, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 24),
        _buildSubmitButton(context, 'Sign In', () async {
          final user = await authManager.signInWithEmail(context, _model.emailAddressTextController.text, _model.passwordTextController.text);
          if (user != null) context.goNamedAuth(CommunitiesWidget.routeName, context.mounted);
        }),
        const SizedBox(height: 16),
        _buildSocialButton(context, 'Continue with Google', 'https://upload.wikimedia.org/wikipedia/commons/5/53/Google_%22G%22_Logo.svg', () async {
          final user = await authManager.signInWithGoogle(context);
          if (user != null) {
            if (context.mounted) {
              final needsSetup = await _checkIfUserDocNeedsSetup();
              if (needsSetup) {
                final result = await showDialog<_GoogleSetupResult>(
                  context: context,
                  barrierDismissible: false,
                  builder: (ctx) => const _GoogleSetupDialog(),
                );
                if (result != null && context.mounted) {
                  await currentUserReference!.set(
                    createUsersRecordData(
                      displayName: result.displayName,
                      teacher: result.isTeacher,
                    ),
                    SetOptions(merge: true),
                  );
                }
              }
            }
            if (context.mounted) {
              context.goNamedAuth(CommunitiesWidget.routeName, context.mounted);
            }
          }
        }),
      ],
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildTextField(BuildContext context, TextEditingController controller, String hint, IconData icon, {bool isPassword = false, bool? visibility, VoidCallback? onToggle}) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: FlutterFlowTheme.of(context).accent3),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? !(visibility ?? false) : false,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: FlutterFlowTheme.of(context).secondaryText),
          suffixIcon: isPassword ? IconButton(icon: Icon(visibility! ? Icons.visibility_rounded : Icons.visibility_off_rounded, color: FlutterFlowTheme.of(context).secondaryText), onPressed: onToggle) : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        style: GoogleFonts.inter(fontSize: 16),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(color: FlutterFlowTheme.of(context).primary.withValues(alpha: 0.2), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: Text(text, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  Widget _buildSocialButton(BuildContext context, String text, String logoUrl, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          side: BorderSide(color: FlutterFlowTheme.of(context).accent3),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.login_rounded, color: FlutterFlowTheme.of(context).secondaryText),
            const SizedBox(width: 12),
            Text(text, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: FlutterFlowTheme.of(context).primaryText)),
          ],
        ),
      ),
    );
  }
}

class _GoogleSetupResult {
  const _GoogleSetupResult({
    required this.displayName,
    required this.isTeacher,
  });

  final String displayName;
  final bool isTeacher;
}

class _GoogleSetupDialog extends StatefulWidget {
  const _GoogleSetupDialog();

  @override
  State<_GoogleSetupDialog> createState() => _GoogleSetupDialogState();
}

class _GoogleSetupDialogState extends State<_GoogleSetupDialog> {
  late TextEditingController _nameController;
  bool _isTeacher = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: currentUserDisplayName.isNotEmpty ? currentUserDisplayName : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return AlertDialog(
      backgroundColor: theme.secondaryBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Row(
        children: [
          Icon(Icons.person_pin_rounded, color: theme.primary, size: 28),
          const SizedBox(width: 10),
          Text('Complete Setup',
              style: theme.typography.titleLarge
                  .copyWith(fontWeight: FontWeight.w900)),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Display Name',
              hintText: 'Enter your name',
              prefixIcon:
                  Icon(Icons.person_outline_rounded, color: theme.primary),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: theme.primaryBackground,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Are you a teacher?',
                  style: theme.typography.bodyLarge
                      .copyWith(fontWeight: FontWeight.w600)),
              Switch.adaptive(
                value: _isTeacher,
                onChanged: (v) => setState(() => _isTeacher = v),
                activeColor: theme.primary,
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Skip'),
        ),
        FilledButton(
          onPressed: () {
            final name = _nameController.text.trim();
            if (name.isEmpty) return;
            Navigator.pop(
              context,
              _GoogleSetupResult(displayName: name, isTeacher: _isTeacher),
            );
          },
          style: FilledButton.styleFrom(
            backgroundColor: theme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text('Continue'),
        ),
      ],
    );
  }
}
