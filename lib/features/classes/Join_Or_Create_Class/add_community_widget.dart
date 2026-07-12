import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import 'dart:ui';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import '/shared/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'add_community_model.dart';
export 'add_community_model.dart';

class AddCommunityWidget extends StatefulWidget {
  const AddCommunityWidget({super.key});

  static String routeName = 'Add_Community';
  static String routePath = '/addCommunity';

  @override
  State<AddCommunityWidget> createState() => _AddCommunityWidgetState();
}

class _AddCommunityWidgetState extends State<AddCommunityWidget> with TickerProviderStateMixin {
  late AddCommunityModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddCommunityModel());
    _model.tabBarController = TabController(vsync: this, length: 2, initialIndex: 0);
    _model.textController1 ??= TextEditingController();
    _model.textController2 ??= TextEditingController();
    _model.textController3 ??= TextEditingController();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primary,
        title: Text('Join or Create', style: GoogleFonts.outfit(color: FlutterFlowTheme.of(context).info, fontWeight: FontWeight.bold)),
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new_rounded, color: FlutterFlowTheme.of(context).info, size: 20), onPressed: () => context.pop()),
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            color: FlutterFlowTheme.of(context).primary,
            child: TabBar(
              controller: _model.tabBarController,
              labelColor: FlutterFlowTheme.of(context).info,
              unselectedLabelColor: FlutterFlowTheme.of(context).info.withValues(alpha: 0.6),
              indicatorColor: FlutterFlowTheme.of(context).info,
              tabs: const [Tab(text: 'Join Class'), Tab(text: 'Create Class')],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _model.tabBarController,
              children: [
                _buildJoinTab(context),
                _buildCreateTab(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJoinTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Enter Class Code', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Ask your teacher for the 6-digit class code to join a community.', style: FlutterFlowTheme.of(context).labelMedium),
          const SizedBox(height: 32),
          _buildTextField(context, _model.textController1!, 'e.g. ABC123', Icons.qr_code_rounded),
          const SizedBox(height: 32),
          _buildActionButton(context, 'Join Community', () async {
            final code = _model.textController1.text.trim().toUpperCase();
            if (code.length < 3) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please enter a valid class code.')),
              );
              return;
            }
            final results = await queryCommunitiesRecordOnce(
              queryBuilder: (q) => q.where('ID', isEqualTo: code),
              limit: 1,
            );
            if (results.isNotEmpty) {
              final community = results.first;
              await currentUserReference!.update({
                'Communities': FieldValue.arrayUnion([community.reference]),
              });
              await community.reference.update({
                'Members': FieldValue.arrayUnion([currentUserReference]),
              });
              if (context.mounted) {
                _showJoinedDialog(context, community.name);
              }
            } else {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Class not found. Please check the code and try again.'),
                  ),
                );
              }
            }
          }),
        ],
      ).animate().fadeIn(),
    );
  }

  Widget _buildCreateTab(BuildContext context) {
    if (!valueOrDefault<bool>(currentUserDocument?.teacher, false)) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_person_rounded, size: 64, color: FlutterFlowTheme.of(context).secondaryText),
              const SizedBox(height: 16),
              Text('Teacher Access Only', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Only teacher accounts can create new communities. If you are a teacher, please update your profile.', textAlign: TextAlign.center, style: TextStyle(color: FlutterFlowTheme.of(context).secondaryText)),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Setup New Class', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          _buildTextField(context, _model.textController2!, 'Class Name (e.g. Physics 101)', Icons.school_rounded),
          const SizedBox(height: 16),
          _buildTextField(context, _model.textController3!, 'Class Code (unique ID)', Icons.key_rounded),
          const SizedBox(height: 32),
          _buildActionButton(context, 'Launch Community', () async {
            final name = _model.textController2.text.trim();
            final code = _model.textController3.text.trim().toUpperCase();

            // Input validation
            if (name.length < 2) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Class name must be at least 2 characters.')),
              );
              return;
            }
            if (code.length < 3) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Class code must be at least 3 characters.')),
              );
              return;
            }

            // Check if code is already taken
            final existing = await queryCommunitiesRecordOnce(
              queryBuilder: (q) => q.where('ID', isEqualTo: code),
              limit: 1,
            );
            if (existing.isNotEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('This class code is already in use. Please choose another.')),
                );
              }
              return;
            }

            if (!context.mounted) return;
            final newRef = CommunitiesRecord.collection.doc();
            await newRef.set(createCommunitiesRecordData(name: name, id: code));
            await newRef.update({'Cooperators': FieldValue.arrayUnion([currentUserReference])});
            await currentUserReference!.update({'Communities': FieldValue.arrayUnion([newRef])});
            if (context.mounted) {
              _showCreatedWithLinkDialog(
                context,
                name,
                code,
              );
            }
          }),
        ],
      ).animate().fadeIn(),
    );
  }

  Widget _buildTextField(BuildContext context, TextEditingController controller, String hint, IconData icon) {
    return Container(
      decoration: BoxDecoration(color: FlutterFlowTheme.of(context).secondaryBackground, borderRadius: BorderRadius.circular(16), border: Border.all(color: FlutterFlowTheme.of(context).accent3)),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: FlutterFlowTheme.of(context).primary),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(boxShadow: [BoxShadow(color: FlutterFlowTheme.of(context).primary.withValues(alpha: 0.2), blurRadius: 15, offset: const Offset(0, 8))]),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: FlutterFlowTheme.of(context).primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), elevation: 0),
        child: Text(text, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  void _showCreatedWithLinkDialog(
      BuildContext context, String className, String classCode) {
    final base = _appBaseUrl;
    final link = '$base/join/$classCode';

    showDialog(
      context: context,
      barrierColor: Colors.black54,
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
                  color:
                      FlutterFlowTheme.of(context).primary.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_circle_rounded,
                    color: FlutterFlowTheme.of(context).primary, size: 44),
              ),
              const SizedBox(height: 20),
              Text('Class Created!',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: FlutterFlowTheme.of(context).primaryText)),
              const SizedBox(height: 8),
              Text(className,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: FlutterFlowTheme.of(context).primary)),
              const SizedBox(height: 8),
              Text('Code: $classCode',
                  style: TextStyle(
                      color: FlutterFlowTheme.of(context).secondaryText)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: link));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Row(
                          children: [
                            Icon(Icons.check_rounded,
                                color: Colors.white, size: 18),
                            SizedBox(width: 8),
                            Text('Invite link copied!'),
                          ],
                        ),
                        backgroundColor:
                            FlutterFlowTheme.of(context).primary,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.link_rounded, color: Colors.white),
                  label: const Text('Copy Invite Link',
                      style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: FlutterFlowTheme.of(context).primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.goNamed(CommunitiesWidget.routeName);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Go to Classes'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get _appBaseUrl => appBaseUrl;

  void _showJoinedDialog(BuildContext context, String className) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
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
                    color: FlutterFlowTheme.of(context).primary.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check_circle_rounded,
                      color: FlutterFlowTheme.of(context).primary, size: 44),
                ),
                const SizedBox(height: 20),
                Text('Welcome!',
                    style: GoogleFonts.outfit(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: FlutterFlowTheme.of(context).primaryText)),
                const SizedBox(height: 8),
                Text('You have joined',
                    style: TextStyle(
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 16)),
                const SizedBox(height: 4),
                Text(className,
                    style: GoogleFonts.outfit(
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
                    child: Text('Let\'s Go!',
                        style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
