import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import '/shared/constants.dart';
import '/features/learning/shared/subject_colors.dart';
import 'dart:ui' as ui;
import '/features/learning/shared/glass_card.dart';
import '/features/learning/shared/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'lessons_model.dart';
export 'lessons_model.dart';

class LessonsWidget extends StatefulWidget {
  const LessonsWidget({
    super.key,
    this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'Lessons';
  static String routePath = '/lessons';

  @override
  State<LessonsWidget> createState() => _LessonsWidgetState();
}

class _LessonsWidgetState extends State<LessonsWidget> {
  late LessonsModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LessonsModel());
    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    _scrollController.dispose();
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
        body: RefreshIndicator(
          onRefresh: () async {
            setState(() {});
            await Future.delayed(const Duration(milliseconds: 600));
          },
          child: CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildSliverHeader(context),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: _buildSearchBar(context),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: _buildFiltersRow(context),
                ),
              ),
              _buildLessonsSliverList(context),
              const SliverPadding(
                padding: EdgeInsets.only(bottom: 100),
                sliver: SliverToBoxAdapter(child: SizedBox()),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNav(context),
      ),
    );
  }

  Widget _buildSliverHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      stretch: true,
      automaticallyImplyLeading: false,
      backgroundColor: FlutterFlowTheme.of(context).primary,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).primary,
                FlutterFlowTheme.of(context).secondary,
              ],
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
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Glass back button
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: BackdropFilter(
                          filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white, size: 18),
                              onPressed: () => context.pop(),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.play_lesson_rounded,
                                color: Colors.white, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              'Course lessons',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    'Course Lessons',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Learn at your own pace',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildSearchBar(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      borderRadius: 16,
      child: TextFormField(
        controller: _model.textController,
        focusNode: _model.textFieldFocusNode,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'Search lessons...',
          hintStyle: theme.labelMedium,
          prefixIcon: Icon(Icons.search_rounded,
              color: theme.primary),
          suffixIcon: _model.textController!.text.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear_rounded,
                      color: theme.secondaryText),
                  onPressed: () {
                    _model.textController?.clear();
                    setState(() {});
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.05, end: 0);
  }

  Widget _buildFiltersRow(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Row(
      children: [
        Expanded(
          child: GlassCard(
            borderRadius: 12,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: FlutterFlowDropDown<String>(
              controller: _model.dropDownValueController ??=
                  FormFieldController<String>(_model.dropDownValue ??= 'All Subjects'),
              options: ['All Subjects', ...subjectList],
              optionLabels: ['All Subjects', ...subjectLabels],
              onChanged: (val) => safeSetState(() => _model.dropDownValue = val),
              width: double.infinity,
              height: 45,
              textStyle: theme.bodyMedium,
              hintText: 'Filter by Subject',
              icon: Icon(Icons.keyboard_arrow_down_rounded,
                  color: theme.secondaryText),
              elevation: 2,
              borderColor: Colors.transparent,
              borderWidth: 0,
              borderRadius: 12,
              margin: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
              hidesUnderline: true,
            ),
          ),
        ),
        if (valueOrDefault<bool>(currentUserDocument?.teacher, false)) ...[
          const SizedBox(width: 10),
          // Modern gradient FAB
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.primary,
                  theme.secondary,
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: theme.primary.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => context.pushNamed(
                  PublishTaskWidget.routeName,
                  queryParameters: {
                    'communityRef': serializeParam(
                        widget.communityRef, ParamType.DocumentReference)
                  }.withoutNulls,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Icon(Icons.add_rounded, color: Colors.white, size: 24),
                ),
              ),
            ),
          ),
        ],
      ],
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.05, end: 0);
  }

  Widget _buildLessonsSliverList(BuildContext context) {
    return StreamBuilder<List<LessonRecord>>(
      stream: queryLessonRecord(
        parent: widget.communityRef,
        queryBuilder: (lessonRecord) =>
            lessonRecord.orderBy('post_Time', descending: true),
      ),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildEmptyState(context);
        }
        if (!snapshot.hasData) {
          // Modern shimmer loading
          return ShimmerLoading(
            itemCount: 5,
            itemHeight: 100,
          );
        }

        List<LessonRecord> lessons = snapshot.data!;

        // Apply subject filter
        final selectedSubject = _model.dropDownValue;
        if (selectedSubject != null &&
            selectedSubject.isNotEmpty &&
            selectedSubject != 'All Subjects') {
          lessons =
              lessons.where((t) => t.subject == selectedSubject).toList();
        }

        // Apply search filter
        final query = _model.textController?.text.toLowerCase().trim() ?? '';
        if (query.isNotEmpty) {
          lessons = lessons
              .where((t) =>
                  t.lessonName.toLowerCase().contains(query) ||
                  t.subject.toLowerCase().contains(query) ||
                  t.teacher.toLowerCase().contains(query))
              .toList();
        }

        if (lessons.isEmpty) {
          return _buildEmptyState(context);
        }

        return SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          sliver: SliverList.separated(
            itemCount: lessons.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              final lesson = lessons[index];
              return _buildLessonCard(context, lesson, index);
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final hasFilter =
        _model.dropDownValue != null && _model.dropDownValue!.isNotEmpty && _model.dropDownValue != 'All Subjects';
    final hasSearch = (_model.textController?.text ?? '').isNotEmpty;

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.primary.withValues(alpha: 0.12),
                      theme.primary.withValues(alpha: 0.03),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  hasFilter || hasSearch
                      ? Icons.search_off_rounded
                      : Icons.play_circle_outline_rounded,
                  size: 54,
                  color: theme.primary.withValues(alpha: 0.4),
                ),
              ).animate().scale(duration: 400.ms, begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
              const SizedBox(height: 24),
              Text(
                hasSearch
                    ? 'No matching lessons'
                    : hasFilter
                        ? 'No lessons in this subject'
                        : 'No lessons yet',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: theme.primaryText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                hasSearch
                    ? 'Try a different search term'
                    : hasFilter
                        ? 'Switch subjects or clear the filter'
                        : 'Lessons will appear here once published',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.secondaryText,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              // Action button for empty state
              if (!hasFilter && !hasSearch)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [theme.primary, theme.secondary],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: theme.primary.withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => context.pop(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Go Back',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn();
  }

  Widget _buildLessonCard(
      BuildContext context, LessonRecord lesson, int index) {
    final theme = FlutterFlowTheme.of(context);
    final palette = subjectPalette(lesson.subject);
    final hasVideo = lesson.video.isNotEmpty;
    final hasFiles = lesson.file.isNotEmpty;

    return GradientGlassCard(
      borderGradient: palette.gradient,
      padding: const EdgeInsets.all(16),
      borderRadius: 20,
      child: InkWell(
        onTap: () => context.pushNamed(
          ViewLessonWidget.routeName,
          queryParameters: {
            'lesson':
                serializeParam(lesson.reference, ParamType.DocumentReference),
            'communityRef': serializeParam(
                widget.communityRef, ParamType.DocumentReference),
          }.withoutNulls,
        ),
        borderRadius: BorderRadius.circular(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subject icon with gradient
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                gradient: palette.softGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Icon(Icons.play_circle_fill_rounded,
                    color: palette.primary, size: 28),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.lessonName,
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: theme.primaryText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  // Subject chip
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: palette.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      lesson.subject,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: palette.primary,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Meta row
                  Row(
                    children: [
                      _buildMetaChip(
                        Icons.person_outline_rounded,
                        lesson.teacher.isNotEmpty ? lesson.teacher : 'Teacher',
                        theme.secondaryText,
                      ),
                      const SizedBox(width: 10),
                      _buildMetaChip(
                        Icons.access_time_rounded,
                        _formatDate(lesson.postTime),
                        theme.secondaryText,
                      ),
                      if (hasVideo) ...[
                        const SizedBox(width: 10),
                        _buildMetaChip(
                          Icons.videocam_rounded,
                          'Video',
                          palette.primary,
                        ),
                      ],
                      if (hasFiles) ...[
                        const SizedBox(width: 10),
                        _buildMetaChip(
                          Icons.insert_drive_file_rounded,
                          '${lesson.file.length} file',
                          palette.primary,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            // Arrow indicator with gradient
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: palette.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.chevron_right_rounded,
                  size: 18, color: palette.primary),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(
        delay: (60 + (index * 40)).ms,
        duration: 350.ms,
        curve: Curves.easeOutCubic);
  }

  Widget _buildMetaChip(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color.withValues(alpha: 0.7)),
        const SizedBox(width: 3),
        Text(
          text,
          style: TextStyle(fontSize: 11, color: color.withValues(alpha: 0.7)),
        ),
      ],
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    final now = DateTime.now();
    final diff = now.difference(date).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return dateTimeFormat("MMM d", date);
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
                _buildNavItem(Icons.home_rounded, false, () {
                  if (valueOrDefault<bool>(currentUserDocument?.teacher, false)) {
                    context.goNamed(TeacherHomeWidget.routeName, queryParameters: {
                      'communityRef': serializeParam(
                          widget.communityRef, ParamType.DocumentReference)
                    }.withoutNulls);
                  } else {
                    context.goNamed(StudentHomeWidget.routeName, queryParameters: {
                      'communityRef': serializeParam(
                          widget.communityRef, ParamType.DocumentReference)
                    }.withoutNulls);
                  }
                }),
                _buildNavItem(Icons.play_lesson_rounded, true, () {}),
                _buildNavItem(Icons.assignment_rounded, false, () {
                  context.pushNamed(TasksWidget.routeName, queryParameters: {
                    'communityRef': serializeParam(
                        widget.communityRef, ParamType.DocumentReference)
                  }.withoutNulls);
                }),
                _buildNavItem(Icons.person_rounded, false, () {
                  context.pushNamed(SettingspageWidget.routeName);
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
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive
                  ? theme.primary
                  : theme.secondaryText,
              size: 26,
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(top: 4),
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
