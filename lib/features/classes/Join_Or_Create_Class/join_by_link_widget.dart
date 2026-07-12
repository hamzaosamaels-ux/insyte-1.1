import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// This widget is shown when someone opens a link like:
///   https://insyte.app/join/CLASSCODE
///
/// It automatically attempts to join the class with that code,
/// shows a success dialog, or an error if the code is invalid.
class JoinByLinkWidget extends StatefulWidget {
  const JoinByLinkWidget({
    super.key,
    required this.classCode,
  });

  final String classCode;

  static String routeName = 'Join_By_Link';
  static String routePath = '/join/:classCode';

  @override
  State<JoinByLinkWidget> createState() => _JoinByLinkWidgetState();
}

class _JoinByLinkWidgetState extends State<JoinByLinkWidget> {
  bool _joining = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tryJoin();
  }

  Future<void> _tryJoin() async {
    if (widget.classCode.trim().isEmpty) {
      setState(() {
        _joining = false;
        _error = 'No class code provided.';
      });
      return;
    }

    try {
      final results = await queryCommunitiesRecordOnce(
        queryBuilder: (q) =>
            q.where('ID', isEqualTo: widget.classCode.trim()).limit(1),
      );

      if (!mounted) return;

      if (results.isNotEmpty) {
        final community = results.first;
        await currentUserReference!.update({
          'Communities': FieldValue.arrayUnion([community.reference])
        });
        await community.reference.update({
          'Members': FieldValue.arrayUnion([currentUserReference])
        });

        if (!mounted) return;
        setState(() => _joining = false);
        _showJoinedDialog(community.name);
      } else {
        setState(() {
          _joining = false;
          _error = 'Class not found. The code "${widget.classCode}" is invalid.';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _joining = false;
        _error = 'Something went wrong. Please try again.';
      });
    }
  }

  void _showJoinedDialog(String className) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context)
                      .primary
                      .withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_circle_rounded,
                    color: FlutterFlowTheme.of(context).primary, size: 44),
              ),
              const SizedBox(height: 20),
              Text('Welcome!',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: FlutterFlowTheme.of(context).primaryText)),
              const SizedBox(height: 8),
              Text('You joined via invite link',
                  style: TextStyle(
                      color: FlutterFlowTheme.of(context).secondaryText,
                      fontSize: 16)),
              const SizedBox(height: 4),
              Text(className,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: FlutterFlowTheme.of(context).primary)),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.goNamed(CommunitiesWidget.routeName);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: FlutterFlowTheme.of(context).primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Go to Classes',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_joining) ...[
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: theme.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 3),
                  ),
                ).animate().shimmer(duration: 1200.ms),
                const SizedBox(height: 24),
                Text(
                  'Joining class...',
                  style: theme.typography.titleMedium
                      .copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  'Code: ${widget.classCode}',
                  style: theme.typography.bodyMedium
                      .copyWith(color: theme.secondaryText),
                ),
              ] else if (_error != null) ...[
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: theme.error.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.error_outline_rounded,
                      color: theme.error, size: 44),
                ),
                const SizedBox(height: 24),
                Text(
                  'Could not join',
                  style: theme.typography.titleMedium
                      .copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: theme.typography.bodyMedium
                      .copyWith(color: theme.secondaryText),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => context.goNamed(AddCommunityWidget.routeName),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Enter Code Manually',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
