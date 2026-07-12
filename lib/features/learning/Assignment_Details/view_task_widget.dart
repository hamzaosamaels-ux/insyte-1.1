import 'dart:async';
import 'dart:ui' as ui;

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_pdf_viewer.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/services/task_completion_service.dart';
import '/features/learning/shared/subject_colors.dart';
import '/features/learning/shared/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'view_task_model.dart';
export 'view_task_model.dart';

class ViewTaskWidget extends StatefulWidget {
  const ViewTaskWidget({
    super.key,
    required this.task,
    this.communityRef,
  });

  final DocumentReference? task;
  final DocumentReference? communityRef;

  static String routeName = 'View_Task';
  static String routePath = '/viewTask';

  @override
  State<ViewTaskWidget> createState() => _ViewTaskWidgetState();
}

class _ViewTaskWidgetState extends State<ViewTaskWidget> {
  late ViewTaskModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ViewTaskModel());
    // Update remaining time every minute
    _countdownTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        body: StreamBuilder<TaskRecord>(
          stream: TaskRecord.getDocument(widget.task!),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final task = snapshot.data!;
            final palette = subjectPalette(task.subject);
            final isOverdue = task.dueDate != null &&
                task.dueDate!.isBefore(DateTime.now());

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _buildSliverHeader(context, task, palette, isOverdue),
                SliverToBoxAdapter(child: _buildBody(context, task, palette)),
                const SliverPadding(
                    padding: EdgeInsets.only(bottom: 40),
                    sliver: SliverToBoxAdapter(child: SizedBox())),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSliverHeader(
      BuildContext context, TaskRecord task, SubjectPalette palette, bool isOverdue) {
    final effectivePalette = isOverdue
        ? SubjectPalette(
            primary: const Color(0xFFEF4444),
            light: const Color(0xFFF87171),
            dark: const Color(0xFFDC2626),
            gradientStart: const Color(0xFFEF4444),
            gradientEnd: const Color(0xFFF97316),
          )
        : palette;

    return SliverAppBar(
      expandedHeight: 260,
      pinned: true,
      stretch: true,
      backgroundColor: effectivePalette.dark,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 18),
              onPressed: () => context.pop(),
            ),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: effectivePalette.gradient,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Subject badge + overdue badge
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          task.subject,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      if (isOverdue) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.warning_amber_rounded,
                                  color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text(
                                'Overdue',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ).animate().fadeIn(duration: 300.ms),
                  const Spacer(),
                  Text(
                    task.taskName,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ).animate().fadeIn(delay: 100.ms),
                  const SizedBox(height: 12),
                  // Teacher & date row
                  Row(
                    children: [
                      if (task.teacher.isNotEmpty) ...[
                        CircleAvatar(
                          radius: 14,
                          backgroundColor: Colors.white.withValues(alpha: 0.25),
                          child: Text(
                            task.teacher.isNotEmpty
                                ? task.teacher[0].toUpperCase()
                                : 'T',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            task.teacher,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      if (task.postTime != null) ...[
                        const SizedBox(width: 16),
                        Icon(Icons.calendar_today_rounded,
                            size: 14,
                            color: Colors.white.withValues(alpha: 0.7)),
                        const SizedBox(width: 4),
                        Text(
                          dateTimeFormat("MMM d, y", task.postTime),
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ],
                  ).animate().fadeIn(delay: 150.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, TaskRecord task, SubjectPalette palette) {
    final theme = FlutterFlowTheme.of(context);
    final isOverdue = task.dueDate != null &&
        task.dueDate!.isBefore(DateTime.now());
    final isDueSoon = task.dueDate != null &&
        task.dueDate!.isAfter(DateTime.now()) &&
        task.dueDate!.difference(DateTime.now()).inDays <= 2;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Due date card with countdown
          if (task.dueDate != null) ...[
            _buildDueDateCard(context, task, palette, isOverdue, isDueSoon, theme)
                .animate()
                .fadeIn(delay: 200.ms)
                .slideY(begin: 0.05, end: 0),
            const SizedBox(height: 24),
          ],

          // Description section
          _buildSectionLabel(context, 'Description', Icons.description_rounded),
          const SizedBox(height: 10),
          GlassCard(
            borderRadius: 16,
            padding: const EdgeInsets.all(18),
            child: Text(
              task.taskContent.isNotEmpty
                  ? task.taskContent
                  : 'No description provided.',
              style: TextStyle(
                fontSize: 15,
                height: 1.7,
                color: task.taskContent.isNotEmpty
                    ? theme.primaryText
                    : theme.secondaryText,
              ),
            ),
          ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.05, end: 0),

          // Attachments section
          if (task.file.isNotEmpty) ...[
            const SizedBox(height: 28),
            _buildSectionLabel(
                context, 'Attachments', Icons.attach_file_rounded),
            const SizedBox(height: 10),
            _buildFileGrid(context, task, theme),
          ],

          // Status section for students
          if (!valueOrDefault<bool>(currentUserDocument?.teacher, false)) ...[
            const SizedBox(height: 28),
            _buildSectionLabel(
                context, 'Your Progress', Icons.trending_up_rounded),
            const SizedBox(height: 10),
            _buildStudentProgress(context, task, palette),
          ],
        ],
      ),
    );
  }

  Widget _buildDueDateCard(BuildContext context, TaskRecord task,
      SubjectPalette palette, bool isOverdue, bool isDueSoon, FlutterFlowTheme theme) {
    final dueDate = task.dueDate!;
    final now = DateTime.now();
    final remaining = dueDate.difference(now);

    // Calculate countdown components
    String countdownText;
    Color countdownColor;
    if (isOverdue) {
      countdownText = 'Overdue by ${(-remaining.inDays)} day(s)';
      countdownColor = const Color(0xFFEF4444);
    } else if (remaining.inDays > 0) {
      countdownText = '${remaining.inDays}d ${remaining.inHours % 24}h remaining';
      countdownColor = isDueSoon ? const Color(0xFFF97316) : palette.primary;
    } else if (remaining.inHours > 0) {
      countdownText = '${remaining.inHours}h ${remaining.inMinutes % 60}m remaining';
      countdownColor = const Color(0xFFF97316);
    } else {
      countdownText = 'Due in ${remaining.inMinutes % 60}m';
      countdownColor = const Color(0xFFEF4444);
    }

    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Timer icon with pulsing effect
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isOverdue
                  ? Colors.red.withValues(alpha: 0.1)
                  : palette.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              isOverdue
                  ? Icons.warning_amber_rounded
                  : isDueSoon
                      ? Icons.timer_rounded
                      : Icons.event_rounded,
              color: countdownColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isOverdue ? 'Past Due' : 'Due Date',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.secondaryText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  dateTimeFormat("EEE, MMM d, y", dueDate),
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
                const SizedBox(height: 4),
                // Countdown bar
                if (!isOverdue) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: remaining.inDays > 7
                          ? 0.15
                          : remaining.inDays > 3
                              ? 0.4
                              : remaining.inDays > 1
                                  ? 0.65
                                  : 0.85,
                      backgroundColor: theme.alternate,
                      valueColor: AlwaysStoppedAnimation<Color>(countdownColor),
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                Row(
                  children: [
                    Icon(Icons.schedule_rounded,
                        size: 12, color: countdownColor),
                    const SizedBox(width: 4),
                    Text(
                      countdownText,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: countdownColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(
      BuildContext context, String label, IconData icon) {
    final theme = FlutterFlowTheme.of(context);
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: theme.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: theme.primary),
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: theme.primaryText,
          ),
        ),
      ],
    );
  }

  Widget _buildFileGrid(BuildContext context, TaskRecord task, FlutterFlowTheme theme) {
    // If single PDF, show full viewer
    if (task.file.length == 1 &&
        task.file.first.toLowerCase().endsWith('.pdf')) {
      return GlassCard(
        borderRadius: 16,
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: Row(
                children: [
                  Icon(Icons.picture_as_pdf_rounded,
                      color: Colors.red.shade400, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      task.file.first.split('/').last,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: theme.primaryText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: theme.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      icon: Icon(Icons.open_in_new_rounded,
                          size: 18, color: theme.primary),
                      onPressed: () => launchURL(task.file.first),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                          minWidth: 36, minHeight: 36),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              child: FlutterFlowPdfViewer(
                networkPath: task.file.first,
                width: double.infinity,
                height: 400,
                horizontalScroll: false,
              ),
            ),
          ],
        ),
      ).animate().fadeIn(delay: 300.ms);
    }

    // Multiple files - show as a list
    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${task.file.length} file(s) attached',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: theme.secondaryText,
            ),
          ),
          const SizedBox(height: 10),
          ...task.file.map((url) => _buildFileRow(context, url)),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildFileRow(BuildContext context, String url) {
    final theme = FlutterFlowTheme.of(context);
    final fileName = url.split('/').last;
    final isPdf = fileName.toLowerCase().endsWith('.pdf');
    final ext = fileName.contains('.') ? fileName.split('.').last.toUpperCase() : 'FILE';

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.alternate.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isPdf
                  ? Colors.red.withValues(alpha: 0.1)
                  : theme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                ext,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: isPdf ? Colors.red : theme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              fileName,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: theme.primaryText,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: Icon(Icons.download_rounded, size: 18, color: theme.primary),
              onPressed: () => launchURL(url),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentProgress(
      BuildContext context, TaskRecord task, SubjectPalette palette) {
    final theme = FlutterFlowTheme.of(context);

    if (widget.communityRef == null) {
      return const SizedBox.shrink();
    }

    return StreamBuilder<ProgressRecord?>(
      stream: TaskCompletionService.progressStream(widget.communityRef!),
      builder: (context, snapshot) {
        final progress = snapshot.data;
        final completedTasks = progress?.completedTasks ?? [];
        final isCompleted = completedTasks.contains(widget.task);
        final totalCompleted = completedTasks.length;

        return GlassCard(
          borderRadius: 16,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Circular progress
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 48,
                          height: 48,
                          child: CircularProgressIndicator(
                            value: isCompleted ? 1.0 : 0.0,
                            strokeWidth: 4,
                            backgroundColor: theme.alternate,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              isCompleted
                                  ? Colors.green
                                  : palette.primary,
                            ),
                          ),
                        ),
                        Icon(
                          isCompleted
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 20,
                          color: isCompleted
                              ? Colors.green
                              : palette.primary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isCompleted ? 'Completed' : 'Mark as Complete',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            color: isCompleted
                                ? Colors.green.shade700
                                : theme.primaryText,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isCompleted
                              ? 'You completed this assignment'
                              : 'Mark this assignment as done',
                          style: TextStyle(
                            fontSize: 13,
                            color: theme.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: isCompleted,
                    onChanged: (_) {
                      TaskCompletionService.toggle(
                        widget.communityRef!,
                        widget.task!,
                      );
                    },
                    activeTrackColor: Colors.green,
                  ),
                ],
              ),
              if (totalCompleted > 0) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.check_circle_rounded,
                        size: 14, color: Colors.green.shade400),
                    const SizedBox(width: 6),
                    Text(
                      '$totalCompleted task${totalCompleted == 1 ? '' : 's'} completed',
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.secondaryText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ).animate().fadeIn(delay: 350.ms);
      },
    );
  }
}
