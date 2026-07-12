import 'dart:ui' as ui;

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import '/shared/constants.dart';
import '/features/learning/shared/subject_colors.dart';
import '/features/learning/shared/glass_card.dart';
import '/features/learning/shared/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'tasks_model.dart';
export 'tasks_model.dart';

class TasksWidget extends StatefulWidget {
  const TasksWidget({
    super.key,
    this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'Tasks';
  static String routePath = '/tasks';

  @override
  State<TasksWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  late TasksModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TasksModel());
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
              _buildTasksSliverList(context),
              SliverPadding(
                padding: const EdgeInsets.only(bottom: 100),
                sliver: SliverToBoxAdapter(child: Container()),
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
                FlutterFlowTheme.of(context).primary.withValues(alpha: 0.7),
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
                            const Icon(Icons.assignment_rounded,
                                color: Colors.white, size: 14),
                            const SizedBox(width: 4),
                            const Text(
                              'Assignments',
                              style: TextStyle(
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
                    'Assignments',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Stay on top of your deadlines',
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
          hintText: 'Search assignments...',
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
                    'communityRef':
                        serializeParam(widget.communityRef, ParamType.DocumentReference)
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

  Widget _buildTasksSliverList(BuildContext context) {
    // Progress stream to know which tasks the current student has completed
    final progressStream = widget.communityRef != null
        ? queryProgressRecord(
            parent: widget.communityRef,
            queryBuilder: (q) =>
                q.where('Student', isEqualTo: currentUserReference).limit(1),
          )
        : null;

    return StreamBuilder<List<ProgressRecord>>(
      stream: progressStream,
      builder: (context, progressSnapshot) {
        final completedTasks = (progressSnapshot.data?.isNotEmpty == true)
            ? progressSnapshot.data!.first.completedTasks
            : <DocumentReference>[];

        return StreamBuilder<List<TaskRecord>>(
          stream: queryTaskRecord(
            parent: widget.communityRef,
            queryBuilder: (taskRecord) =>
                taskRecord.orderBy('Post_Time', descending: true),
          ),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _buildEmptyState(context);
            }
            if (!snapshot.hasData) {
              return ShimmerLoading(
                itemCount: 5,
                itemHeight: 100,
              );
            }

            List<TaskRecord> tasks = snapshot.data!;

            // Apply subject filter
            final selectedSubject = _model.dropDownValue;
            if (selectedSubject != null &&
                selectedSubject.isNotEmpty &&
                selectedSubject != 'All Subjects') {
              tasks = tasks.where((t) => t.subject == selectedSubject).toList();
            }

            // Apply search filter
            final query = _model.textController?.text.toLowerCase().trim() ?? '';
            if (query.isNotEmpty) {
              tasks = tasks
                  .where((t) =>
                      t.taskName.toLowerCase().contains(query) ||
                      t.subject.toLowerCase().contains(query) ||
                      t.teacher.toLowerCase().contains(query))
                  .toList();
            }

            if (tasks.isEmpty) {
              return _buildEmptyState(context);
            }

            return SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              sliver: SliverList.separated(
                itemCount: tasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  final isCompleted = completedTasks.contains(task.reference);
                  return _buildTaskCard(context, task, index,
                      isCompleted: isCompleted);
                },
              ),
            );
          },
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
                      : Icons.assignment_rounded,
                  size: 54,
                  color: theme.primary.withValues(alpha: 0.4),
                ),
              ).animate().scale(duration: 400.ms, begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
              const SizedBox(height: 24),
              Text(
                hasSearch
                    ? 'No matching assignments'
                    : hasFilter
                        ? 'No assignments in this subject'
                        : 'No assignments yet',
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
                        : 'Assignments will appear here once posted',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.secondaryText,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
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

  Widget _buildTaskCard(BuildContext context, TaskRecord task, int index,
      {bool isCompleted = false}) {
    final theme = FlutterFlowTheme.of(context);
    final palette = subjectPalette(task.subject);
    final isOverdue = task.dueDate != null && task.dueDate!.isBefore(DateTime.now());
    final isDueSoon = task.dueDate != null &&
        task.dueDate!.isAfter(DateTime.now()) &&
        task.dueDate!.difference(DateTime.now()).inDays <= 2;

    // Determine urgency styling
    String urgencyLabel = '';
    Color urgencyColor = Colors.transparent;
    if (isOverdue) {
      urgencyLabel = 'Overdue';
      urgencyColor = const Color(0xFFEF4444);
    } else if (isDueSoon) {
      urgencyLabel = 'Due soon';
      urgencyColor = const Color(0xFFF97316);
    }

    return GradientGlassCard(
      borderGradient: isCompleted
          ? LinearGradient(
              colors: [Colors.green.shade400, Colors.green.shade300],
            )
          : isOverdue
              ? LinearGradient(
                  colors: [Colors.red.shade400, Colors.red.shade300],
                )
              : palette.gradient,
      padding: const EdgeInsets.all(16),
      borderRadius: 20,
      child: InkWell(
        onTap: () => context.pushNamed(
          ViewTaskWidget.routeName,
          queryParameters: {
            'task': serializeParam(task.reference, ParamType.DocumentReference),
            'communityRef':
                serializeParam(widget.communityRef, ParamType.DocumentReference),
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
                child: Icon(
                  isCompleted ? Icons.check_circle_rounded : Icons.assignment_rounded,
                  color: isCompleted ? Colors.green.shade500 : palette.primary,
                  size: 26,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title row with badges
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          task.taskName,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            decoration:
                                isCompleted ? TextDecoration.lineThrough : null,
                            color: isCompleted
                                ? theme.secondaryText
                                : theme.primaryText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isCompleted)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  size: 12, color: Colors.green.shade600),
                              const SizedBox(width: 3),
                              Text(
                                'Done',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (!isCompleted && urgencyLabel.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: urgencyColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            urgencyLabel,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: urgencyColor,
                            ),
                          ),
                        ),
                      ],
                    ],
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
                      task.subject,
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
                        task.teacher.isNotEmpty ? task.teacher : 'Teacher',
                        theme.secondaryText,
                      ),
                      const SizedBox(width: 10),
                      _buildMetaChip(
                        Icons.calendar_today_rounded,
                        _formatDate(task.postTime),
                        theme.secondaryText,
                      ),
                      if (task.dueDate != null) ...[
                        const SizedBox(width: 10),
                        _buildMetaChip(
                          Icons.schedule_rounded,
                          _formatDueDate(task.dueDate!),
                          isOverdue
                              ? Colors.red
                              : isDueSoon
                                  ? Colors.orange
                                  : theme.secondaryText,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            // Arrow indicator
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

  String _formatDueDate(DateTime date) {
    final now = DateTime.now();
    final diff = date.difference(now).inDays;
    if (diff < 0) return '${-diff}d overdue';
    if (diff == 0) return 'Due today';
    if (diff == 1) return 'Due tomorrow';
    if (diff <= 7) return 'Due in $diff days';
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
                      'communityRef':
                          serializeParam(widget.communityRef, ParamType.DocumentReference)
                    }.withoutNulls);
                  } else {
                    context.goNamed(StudentHomeWidget.routeName, queryParameters: {
                      'communityRef':
                          serializeParam(widget.communityRef, ParamType.DocumentReference)
                    }.withoutNulls);
                  }
                }),
                _buildNavItem(Icons.play_lesson_rounded, false, () {
                  context.pushNamed(LessonsWidget.routeName, queryParameters: {
                    'communityRef':
                        serializeParam(widget.communityRef, ParamType.DocumentReference)
                  }.withoutNulls);
                }),
                _buildNavItem(Icons.assignment_rounded, true, () {}),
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
