import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import '/shared/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'communities_model.dart';
export 'communities_model.dart';

class CommunitiesWidget extends StatefulWidget {
  const CommunitiesWidget({super.key});

  static String routeName = 'Communities';
  static String routePath = '/communities';

  @override
  State<CommunitiesWidget> createState() => _CommunitiesWidgetState();
}

class _CommunitiesWidgetState extends State<CommunitiesWidget> {
  late CommunitiesModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CommunitiesModel());

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.users = await queryUsersRecordOnce();
      _model.communities = (currentUserDocument?.communities.toList() ?? [])
          .toList()
          .cast<DocumentReference>();
      safeSetState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primaryBackground,
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: false,
        title: Text('CLASSES', style: theme.typography.titleLarge.copyWith(letterSpacing: 2, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(Icons.add_rounded, color: theme.primaryText),
            onPressed: () => context.pushNamed(AddCommunityWidget.routeName),
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: theme.primaryText),
            onPressed: () => context.pushNamed(SettingspageWidget.routeName),
          ),
        ],
      ),
      body: AuthUserStreamWidget(
        builder: (context) {
          final communities = currentUserDocument?.communities.toList() ?? [];
          if (communities.isEmpty) {
            return _buildEmptyState(context);
          }
          return ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: communities.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final communityRef = communities[index];
              return StreamBuilder<CommunitiesRecord>(
                stream: CommunitiesRecord.getDocument(communityRef),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const SizedBox(height: 100);
                  final community = snapshot.data!;
                  return _buildMinimalCommunityCard(context, community, communityRef, index);
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school_outlined, size: 64, color: theme.alternate),
          const SizedBox(height: 16),
          Text('No classes yet.', style: theme.typography.titleMedium),
          const SizedBox(height: 8),
          FFButtonWidget(
            onPressed: () => context.pushNamed(AddCommunityWidget.routeName),
            text: 'Join your first class',
            options: FFButtonOptions(
              width: 200,
              height: 44,
              color: theme.primary,
              textStyle: theme.typography.bodyMedium.copyWith(color: theme.primaryBackground),
              borderRadius: BorderRadius.circular(22),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMinimalCommunityCard(BuildContext context, CommunitiesRecord community, DocumentReference ref, int index) {
    final theme = FlutterFlowTheme.of(context);
    return InkWell(
      onTap: () async {
        await currentUserReference?.update({'currentcommunity': ref});
        final isTeacher = valueOrDefault<bool>(currentUserDocument?.teacher, false);
        context.pushNamed(
          isTeacher ? TeacherHomeWidget.routeName : StudentHomeWidget.routeName,
          queryParameters: {'communityRef': serializeParam(ref, ParamType.DocumentReference)}.withoutNulls,
        );
      },
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(community.name, style: theme.typography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Code: ${community.id}', style: theme.typography.labelSmall),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: theme.secondaryText),
              ],
            ),
            if (valueOrDefault<bool>(currentUserDocument?.teacher, false))
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _copyInviteLink(community.id, community.name),
                    icon: Icon(Icons.link_rounded, size: 16, color: theme.primary),
                    label: Text('Copy Invite Link',
                        style: theme.typography.labelSmall
                            .copyWith(color: theme.primary)),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: theme.primary.withValues(alpha: 0.3)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 6),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 50).ms).slideX(begin: 0.1, end: 0);  }

  void _copyInviteLink(String classId, String className) {
    final base = _appBaseUrl;
    final link = '$base/join/$classId';
    Clipboard.setData(ClipboardData(text: link));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text('Invite link copied for $className!')),
          ],
        ),
        backgroundColor: FlutterFlowTheme.of(context).primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  String get _appBaseUrl => appBaseUrl;
}
