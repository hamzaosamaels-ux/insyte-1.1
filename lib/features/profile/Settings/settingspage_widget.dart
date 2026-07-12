import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import '/l10n/app_localizations.dart';
import '/main.dart';
import 'settingspage_model.dart';
export 'settingspage_model.dart';

class SettingspageWidget extends StatefulWidget {
  const SettingspageWidget({super.key});

  static String routeName = 'Settingspage';
  static String routePath = '/settingspage';

  @override
  State<SettingspageWidget> createState() => _SettingspageWidgetState();
}

class _SettingspageWidgetState extends State<SettingspageWidget> {
  late SettingspageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingspageModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final loc = AppLocalizations.of(context);
    final localeProvider = context.watch<LocaleProvider>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildProfileHeader(context, theme),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildSectionTitle(context, theme, loc.preferences),
                  const SizedBox(height: 8),
                  _buildSettingsTile(
                    context,
                    theme,
                    icon: Icons.dark_mode_rounded,
                    title: loc.darkMode,
                    trailing: Switch.adaptive(
                      value: Theme.of(context).brightness == Brightness.dark,
                      activeTrackColor: theme.primary,
                      onChanged: (v) {
                        if (v) {
                          MyApp.of(context).setThemeMode(ThemeMode.dark);
                        } else {
                          MyApp.of(context).setThemeMode(ThemeMode.light);
                        }
                      },
                    ),
                  ),
                  _buildSettingsTile(
                    context,
                    theme,
                    icon: Icons.language_rounded,
                    title: loc.language,
                    subtitle: localeProvider.locale.languageCode == 'ar'
                        ? 'العربية'
                        : 'English',
                    onTap: () => _showLanguagePicker(context, localeProvider, theme),
                  ),
                  const SizedBox(height: 32),
                  _buildSectionTitle(context, theme, loc.account),
                  const SizedBox(height: 8),
                  _buildSettingsTile(
                    context,
                    theme,
                    icon: Icons.person_rounded,
                    title: 'My Locker',
                    subtitle: 'Customize your avatar',
                    onTap: () => context.pushNamed(AvatarSelctionWidget.routeName),
                  ),
                  _buildSettingsTile(
                    context,
                    theme,
                    icon: Icons.info_outline_rounded,
                    title: loc.helpFAQ,
                    subtitle: 'Common questions & answers',
                    onTap: () => context.pushNamed(MostAskedQuestionsWidget.routeName),
                  ),
                  const SizedBox(height: 40),
                  _buildSignOutButton(context, theme, loc),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, FlutterFlowTheme theme) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        bottom: 32,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.primary, theme.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 20),
                onPressed: () => context.pop(),
              ),
              const Spacer(),
              Text(
                'Settings',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: 16),
          AuthUserStreamWidget(
            builder: (context) => Column(
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    backgroundColor: Colors.white24,
                    backgroundImage: currentUserPhoto.isNotEmpty
                        ? NetworkImage(currentUserPhoto)
                        : null,
                    child: currentUserPhoto.isEmpty
                        ? const Icon(Icons.person_rounded,
                            color: Colors.white, size: 44)
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  currentUserDisplayName.isNotEmpty
                      ? currentUserDisplayName
                      : 'User',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  currentUserEmail,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.15, end: 0);
  }

  Widget _buildSectionTitle(
      BuildContext context, FlutterFlowTheme theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 16,
            decoration: BoxDecoration(
              color: theme.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              color: theme.secondaryText,
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context,
    FlutterFlowTheme theme, {
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.alternate.withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: theme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: theme.primary, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: theme.primaryText,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 13,
                            color: theme.secondaryText,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null)
                  trailing
                else if (onTap != null)
                  Icon(Icons.chevron_right_rounded,
                      color: theme.secondaryText, size: 22),
              ],
            ),
          ).animate().fadeIn().slideX(begin: 0.04, end: 0),
        ),
      ),
    );
  }

  Widget _buildSignOutButton(
      BuildContext context, FlutterFlowTheme theme, AppLocalizations loc) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () async {
          final confirm = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              backgroundColor: theme.secondaryBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text('Sign Out'),
              content: const Text('Are you sure you want to sign out?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text('Cancel',
                      style: TextStyle(color: theme.secondaryText)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child:
                      Text('Sign Out', style: TextStyle(color: theme.error)),
                ),
              ],
            ),
          );
          if (confirm == true) {
            await authManager.signOut();
            if (context.mounted) {
              context.goNamed(WelcomeWidget.routeName);
            }
          }
        },
        icon: Icon(Icons.logout_rounded, color: theme.error, size: 20),
        label: Text(
          loc.signOut,
          style: TextStyle(
            color: theme.error,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: theme.error.withValues(alpha: 0.3)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  void _showLanguagePicker(
    BuildContext context,
    LocaleProvider localeProvider,
    FlutterFlowTheme theme,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: theme.secondaryBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.accent3,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Language',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
                const SizedBox(height: 16),
                _buildLanguageOption(
                  context,
                  'English',
                  'en',
                  localeProvider.locale.languageCode == 'en',
                  localeProvider,
                  theme,
                ),
                const SizedBox(height: 8),
                _buildLanguageOption(
                  context,
                  'العربية',
                  'ar',
                  localeProvider.locale.languageCode == 'ar',
                  localeProvider,
                  theme,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String title,
    String code,
    bool isSelected,
    LocaleProvider localeProvider,
    FlutterFlowTheme theme,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? theme.accent1 : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? theme.primary : theme.alternate,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? theme.primary : theme.primaryText,
          ),
        ),
        subtitle: !isSelected
            ? Text(
                code == 'ar'
                    ? 'Arabic language only (English layout)'
                    : 'English language',
                style: TextStyle(fontSize: 12, color: theme.secondaryText),
              )
            : null,
        trailing: isSelected
            ? Icon(Icons.check_circle_rounded,
                color: theme.primary, size: 24)
            : null,
        onTap: () {
          localeProvider.setLocale(Locale(code, ''));
          Navigator.pop(context);
        },
      ),
    );
  }
}
