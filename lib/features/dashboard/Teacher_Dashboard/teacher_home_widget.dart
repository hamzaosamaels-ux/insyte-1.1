import 'dart:ui' as ui;

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import '/features/learning/shared/glass_card.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'teacher_home_model.dart';
export 'teacher_home_model.dart';

class TeacherHomeWidget extends StatefulWidget {
  const TeacherHomeWidget({
    super.key,
    this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'Teacher_Home';
  static String routePath = '/teacherHome';

  @override
  State<TeacherHomeWidget> createState() => _TeacherHomeWidgetState();
}

class _TeacherHomeWidgetState extends State<TeacherHomeWidget> {
  late TeacherHomeModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TeacherHomeModel());
    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      _buildMakePostButton(context),
                      const SizedBox(height: 24),
                      _buildSearchBar(context),
                      const SizedBox(height: 24),
                      _buildStudentList(context),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
            _buildBottomNav(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.primary, theme.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Teacher Panel',
                      style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 14)),
                  const SizedBox(height: 2),
                  Text('Class Management',
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                ],
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.settings_rounded,
                          color: Colors.white),
                      onPressed: () =>
                          context.pushNamed(SettingspageWidget.routeName),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildMakePostButton(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [theme.primary, theme.secondary],
        ),
        boxShadow: [
          BoxShadow(
            color: theme.primary.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            context.pushNamed(PublishTaskWidget.routeName, queryParameters: {
              'communityRef': serializeParam(
                  widget.communityRef, ParamType.DocumentReference)
            }.withoutNulls);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_circle_outline_rounded,
                    color: Colors.white, size: 24),
                const SizedBox(width: 10),
                Text(
                  'Create New Assignment',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.1, end: 0);
  }

  Widget _buildSearchBar(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: TextFormField(
        controller: _model.textController,
        focusNode: _model.textFieldFocusNode,
        decoration: InputDecoration(
          hintText: 'Search students...',
          hintStyle: theme.labelMedium,
          prefixIcon:
              Icon(Icons.search_rounded, color: theme.primary),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
        style: theme.bodyLarge,
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildStudentList(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    if (widget.communityRef == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Text('No community selected',
              style: TextStyle(color: theme.secondaryText)),
        ),
      );
    }

    return StreamBuilder<List<UsersRecord>>(
      stream: queryUsersRecord(
        queryBuilder: (usersRecord) => usersRecord.where(
            'Communities', arrayContains: widget.communityRef),
      ),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(40),
            child: Center(
              child: Text('Could not load students',
                  style: TextStyle(color: theme.secondaryText)),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        List<UsersRecord> students = snapshot.data!;

        // Filter by search
        final query = _model.textController?.text.toLowerCase().trim() ?? '';
        if (query.isNotEmpty) {
          students = students
              .where((s) =>
                  s.displayName.toLowerCase().contains(query) ||
                  s.email.toLowerCase().contains(query))
              .toList();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: theme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.people_rounded,
                      size: 16, color: theme.primary),
                ),
                const SizedBox(width: 10),
                Text('Students (${students.length})',
                    style: GoogleFonts.outfit(
                        fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            if (students.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    query.isNotEmpty
                        ? 'No matching students'
                        : 'No students in this class yet',
                    style: TextStyle(color: theme.secondaryText),
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: students.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final student = students[index];
                  return GlassCard(
                    key: ValueKey('student_${student.reference.id}'),
                    borderRadius: 16,
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                theme.primary.withValues(alpha: 0.12),
                                theme.secondary.withValues(alpha: 0.06),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: student.photoUrl.isNotEmpty
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.network(student.photoUrl,
                                      fit: BoxFit.cover),
                                )
                              : Icon(Icons.person_rounded,
                                  color: theme.primary, size: 26),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(student.displayName,
                                  style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15)),
                              const SizedBox(height: 2),
                              Text(student.email,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: theme.secondaryText)),
                            ],
                          ),
                        ),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: theme.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.chevron_right_rounded,
                              size: 18, color: theme.primary),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(
                      delay: (60 + (index * 40)).ms,
                      duration: 300.ms,
                      curve: Curves.easeOutCubic);
                },
              ),
          ],
        );
      },
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(Icons.home_rounded, true, () {}),
                _buildNavItem(Icons.play_lesson_rounded, false, () {
                  context.pushNamed(LessonsWidget.routeName,
                      queryParameters: {
                        'communityRef': serializeParam(
                            widget.communityRef, ParamType.DocumentReference)
                      }.withoutNulls);
                }),
                _buildNavItem(Icons.assignment_rounded, false, () {
                  context.pushNamed(TasksWidget.routeName,
                      queryParameters: {
                        'communityRef': serializeParam(
                            widget.communityRef, ParamType.DocumentReference)
                      }.withoutNulls);
                }),
                _buildNavItem(Icons.chat_rounded, false, () {
                  context.pushNamed(MediaWidget.routeName, queryParameters: {
                    'communityRef': serializeParam(
                        widget.communityRef, ParamType.DocumentReference)
                  }.withoutNulls);
                }),
                _buildNavItem(Icons.calendar_month_rounded, false, () {
                  context.pushNamed(CalendarInsyteWidget.routeName,
                      queryParameters: {
                        'communityRef': serializeParam(
                            widget.communityRef, ParamType.DocumentReference)
                      }.withoutNulls);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, bool isActive, VoidCallback onTap) {
    final theme = FlutterFlowTheme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? theme.primary : theme.secondaryText,
              size: 24,
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(top: 3),
              height: isActive ? 4 : 0,
              width: isActive ? 4 : 0,
              decoration: BoxDecoration(
                color: theme.primary,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
