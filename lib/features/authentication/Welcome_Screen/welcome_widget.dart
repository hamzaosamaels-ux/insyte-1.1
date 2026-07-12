import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'welcome_model.dart';
export 'welcome_model.dart';

class WelcomeWidget extends StatefulWidget {
  const WelcomeWidget({super.key});

  static String routeName = 'Welcome';
  static String routePath = '/welcome';

  @override
  State<WelcomeWidget> createState() => _WelcomeWidgetState();
}

class _WelcomeWidgetState extends State<WelcomeWidget> {
  late WelcomeModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WelcomeModel());
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.primaryBackground, theme.secondaryBackground],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [theme.primary, theme.secondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: theme.primary.withValues(alpha: 0.3),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 60),
                ).animate().fadeIn(duration: 800.ms).scale(begin: const Offset(0.8, 0.8)).shimmer(duration: 2.seconds),
                const SizedBox(height: 48),
                GradientText(
                  'Insyte.',
                  style: theme.typography.displayLarge.copyWith(
                    fontSize: 72,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -3,
                  ),
                  colors: [theme.primary, theme.secondary],
                ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2, end: 0),
                const SizedBox(height: 16),
                Text(
                  'THE FUTURE OF INTELLIGENT LEARNING',
                  textAlign: TextAlign.center,
                  style: theme.typography.labelSmall.copyWith(
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    color: theme.secondaryText,
                  ),
                ).animate().fadeIn(delay: 400.ms),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0),
                  child: FFButtonWidget(
                    onPressed: () async => context.pushNamed(AuthenticationWidget.routeName),
                    text: 'START EXPERIENCE',
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 70,
                      color: theme.primary,
                      textStyle: theme.typography.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                      elevation: 10,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.5, end: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
