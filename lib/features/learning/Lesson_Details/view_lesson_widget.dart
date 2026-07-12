import 'dart:ui' as ui;

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_pdf_viewer.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/features/learning/shared/subject_colors.dart';
import '/features/learning/shared/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'view_lesson_model.dart';
export 'view_lesson_model.dart';

class ViewLessonWidget extends StatefulWidget {
  const ViewLessonWidget({
    super.key,
    required this.lesson,
    this.communityRef,
  });

  final DocumentReference? lesson;
  final DocumentReference? communityRef;

  static String routeName = 'View_Lesson';
  static String routePath = '/viewLesson';

  @override
  State<ViewLessonWidget> createState() => _ViewLessonWidgetState();
}

class _ViewLessonWidgetState extends State<ViewLessonWidget> {
  late ViewLessonModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ViewLessonModel());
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
        body: StreamBuilder<LessonRecord>(
          stream: LessonRecord.getDocument(widget.lesson!),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final lesson = snapshot.data!;
            final palette = subjectPalette(lesson.subject);

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _buildHeader(context, lesson, palette),
                SliverToBoxAdapter(
                  child: _buildBody(context, lesson, palette),
                ),
                const SliverPadding(
                  padding: EdgeInsets.only(bottom: 40),
                  sliver: SliverToBoxAdapter(child: SizedBox()),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(
      BuildContext context, LessonRecord lesson, SubjectPalette palette) {
    return SliverAppBar(
      expandedHeight: 260,
      pinned: true,
      stretch: true,
      backgroundColor: palette.dark,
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
            gradient: palette.gradient,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Subject badge
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      lesson.subject,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ).animate().fadeIn(duration: 300.ms),
                  const SizedBox(height: 12),
                  // Lesson title
                  Text(
                    lesson.lessonName,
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
                      if (lesson.teacher.isNotEmpty) ...[
                        CircleAvatar(
                          radius: 14,
                          backgroundColor: Colors.white.withValues(alpha: 0.25),
                          child: Text(
                            lesson.teacher[0].toUpperCase(),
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
                            lesson.teacher,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      if (lesson.postTime != null) ...[
                        const SizedBox(width: 16),
                        Icon(Icons.access_time_rounded,
                            size: 14, color: Colors.white.withValues(alpha: 0.7)),
                        const SizedBox(width: 4),
                        Text(
                          dateTimeFormat("MMM d, y", lesson.postTime),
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

  Widget _buildBody(
      BuildContext context, LessonRecord lesson, SubjectPalette palette) {
    final theme = FlutterFlowTheme.of(context);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quick info chips
          if (lesson.file.isNotEmpty || lesson.video.isNotEmpty) ...[
            GlassCard(
              padding: const EdgeInsets.all(14),
              borderRadius: 14,
              child: Row(
                children: [
                  if (lesson.video.isNotEmpty) ...[
                    _buildInfoChip(
                        Icons.videocam_rounded,
                        '${lesson.video.length} Video(s)',
                        palette.primary,
                        theme),
                    if (lesson.file.isNotEmpty) const SizedBox(width: 12),
                  ],
                  if (lesson.file.isNotEmpty)
                    _buildInfoChip(
                        Icons.insert_drive_file_rounded,
                        '${lesson.file.length} Resource(s)',
                        palette.primary,
                        theme),
                  const Spacer(),
                  _buildInfoChip(
                      Icons.schedule_rounded,
                      _estimateReadingTime(lesson),
                      theme.secondaryText,
                      theme),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.05, end: 0),
            const SizedBox(height: 24),
          ],

          // Overview section
          _buildSectionHeader(context, 'Overview', Icons.menu_book_rounded),
          const SizedBox(height: 10),
          GlassCard(
            borderRadius: 16,
            padding: const EdgeInsets.all(18),
            child: Text(
              lesson.lessonContent.isNotEmpty
                  ? lesson.lessonContent
                  : 'No content provided for this lesson.',
              style: TextStyle(
                fontSize: 15,
                height: 1.7,
                color: lesson.lessonContent.isNotEmpty
                    ? theme.primaryText
                    : theme.secondaryText,
              ),
            ),
          ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.05, end: 0),

          // Video section
          if (lesson.video.isNotEmpty) ...[
            const SizedBox(height: 28),
            _buildSectionHeader(
                context, 'Video Lesson', Icons.videocam_rounded),
            const SizedBox(height: 10),
            ...lesson.video.map((url) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassCard(
                    borderRadius: 16,
                    padding: EdgeInsets.zero,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: FlutterFlowVideoPlayer(
                        path: url,
                        videoType: VideoType.network,
                        width: double.infinity,
                        autoPlay: false,
                        looping: false,
                        showControls: true,
                        allowFullScreen: true,
                      ),
                    ),
                  ),
                )),
          ],

          // Resources section
          if (lesson.file.isNotEmpty) ...[
            const SizedBox(height: 28),
            _buildSectionHeader(
                context, 'Resources', Icons.folder_rounded),
            const SizedBox(height: 10),
            GlassCard(
              borderRadius: 16,
              padding: EdgeInsets.zero,
              child: Column(
                children: lesson.file
                    .asMap()
                    .entries
                    .map((entry) => _buildFileTile(
                        context, entry.value, entry.key, lesson.file.length))
                    .toList(),
              ),
            ).animate().fadeIn(delay: 400.ms),

            // PDF preview for first file if it's a PDF
            if (lesson.file.length == 1 &&
                lesson.file.first.toLowerCase().contains('.pdf')) ...[
              const SizedBox(height: 16),
              GlassCard(
                borderRadius: 16,
                padding: EdgeInsets.zero,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: FlutterFlowPdfViewer(
                    networkPath: lesson.file.first,
                    width: double.infinity,
                    height: 500,
                    horizontalScroll: false,
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms),
            ],
          ],

          // Student progress section
          if (!valueOrDefault<bool>(currentUserDocument?.teacher, false)) ...[
            const SizedBox(height: 28),
            _buildSectionHeader(
                context, 'Progress', Icons.trending_up_rounded),
            const SizedBox(height: 10),
            _buildProgressCard(context, theme, palette),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
      BuildContext context, String title, IconData icon) {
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
          title,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: theme.primaryText,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChip(
      IconData icon, String label, Color color, FlutterFlowTheme theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileTile(
      BuildContext context, String url, int index, int total) {
    final theme = FlutterFlowTheme.of(context);
    final fileName = url.split('/').last;
    final isPdf = fileName.toLowerCase().contains('.pdf');
    final ext = fileName.contains('.')
        ? fileName.split('.').last.toUpperCase()
        : 'FILE';

    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          border: index < total - 1
              ? Border(
                  bottom: BorderSide(
                      color: theme.alternate.withValues(alpha: 0.2)))
              : null,
        ),
        child: ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isPdf
                  ? Colors.red.withValues(alpha: 0.08)
                  : theme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                ext,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isPdf ? Colors.red : theme.primary,
                ),
              ),
            ),
          ),
          title: Text(
            fileName,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: theme.primaryText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Container(
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: Icon(Icons.download_rounded,
                  size: 18, color: theme.primary),
              onPressed: () => launchURL(url),
            ),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
        ),
      ),
    );
  }

  Widget _buildProgressCard(
      BuildContext context, FlutterFlowTheme theme, SubjectPalette palette) {
    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Circular progress indicator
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
                        value: 0.0,
                        strokeWidth: 4,
                        backgroundColor: theme.alternate,
                        valueColor: AlwaysStoppedAnimation<Color>(palette.primary),
                      ),
                    ),
                    Text(
                      '0%',
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: palette.primary,
                      ),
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
                      'Mark as Read',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: theme.primaryText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Track which lessons you have completed',
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              Switch.adaptive(
                value: false,
                onChanged: (_) {},
                activeTrackColor: palette.primary,
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.0,
              backgroundColor: theme.alternate,
              valueColor: AlwaysStoppedAnimation<Color>(palette.primary),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Not started yet',
            style: TextStyle(
              fontSize: 12,
              color: theme.secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  String _estimateReadingTime(LessonRecord lesson) {
    final contentLength = lesson.lessonContent.length;
    final words = contentLength / 5;
    final minutes = (words / 200).ceil();
    if (minutes < 1) return '<1 min read';
    return '$minutes min read';
  }
}
