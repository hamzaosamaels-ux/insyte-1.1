import 'dart:ui' as ui;

import 'package:google_generative_ai/google_generative_ai.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import '/services/ai_config.dart';
import '/services/ai_service.dart';
import '/features/learning/shared/glass_card.dart';
import '/features/learning/shared/subject_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'student_home_model.dart';
export 'student_home_model.dart';

class StudentHomeWidget extends StatefulWidget {
  const StudentHomeWidget({
    super.key,
    this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'Student_Home';
  static String routePath = '/studentHome';

  @override
  State<StudentHomeWidget> createState() => _StudentHomeWidgetState();
}

class _StudentHomeWidgetState extends State<StudentHomeWidget>
    with TickerProviderStateMixin {
  late StudentHomeModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StudentHomeModel());
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _model.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: theme.primaryBackground.withValues(alpha: 0.86),
          automaticallyImplyLeading: false,
          elevation: 0,
          toolbarHeight: 78,
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
              child: const SizedBox.expand(),
            ),
          ),
          title: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [theme.primary, theme.secondary],
              ).createShader(bounds),
              child: Text(
                'INSYTE',
                style: TextStyle(
                  letterSpacing: 3,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  fontSize: 28,
                ),
              ),
            ),
          ),
          actions: [_buildHeaderAction(context, theme)],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(62),
            child: _buildTabs(context),
          ),
        ),
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.primaryBackground,
                    theme.secondaryBackground,
                  ],
                ),
              ),
            ),
            TabBarView(
              controller: _tabController,
              children: [
                _buildPlayTab(context),
                _buildScheduleTab(context),
                _buildLockerTab(context),
                _buildCareerTab(context),
              ],
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAIChat(context),
          backgroundColor: theme.primary,
          foregroundColor: Colors.black,
          elevation: 8,
          child: const Icon(Icons.auto_awesome_rounded, size: 30),
        ).animate(onPlay: (controller) => controller.repeat()).shimmer(
              duration: 2200.ms,
              color: Colors.white.withValues(alpha: 0.35),
            ),
      ),
    );
  }

  Widget _buildTabs(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            height: 46,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: theme.secondaryBackground.withValues(alpha: 0.78),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: theme.alternate.withValues(alpha: 0.28)),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(9),
                gradient: LinearGradient(
                  colors: [theme.primary, theme.secondary],
                ),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: theme.secondaryText,
              tabs: const [
                Tab(icon: Icon(Icons.dashboard_rounded, size: 22)),
                Tab(icon: Icon(Icons.event_rounded, size: 22)),
                Tab(icon: Icon(Icons.inventory_2_rounded, size: 22)),
                Tab(icon: Icon(Icons.leaderboard_rounded, size: 22)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAIChat(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _AIChatSheet(communityRef: widget.communityRef),
    );
  }

  Widget _buildHeaderAction(BuildContext context, FlutterFlowTheme theme) {
    return Padding(
      padding: const EdgeInsets.only(right: 16, top: 8),
      child: InkWell(
        onTap: () => context.pushNamed(SettingspageWidget.routeName),
        borderRadius: BorderRadius.circular(24),
        child: AuthUserStreamWidget(
          builder: (context) => Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [theme.primary, theme.secondary],
              ),
            ),
            child: CircleAvatar(
              radius: 19,
              backgroundColor: theme.secondaryBackground,
              backgroundImage: currentUserPhoto.isNotEmpty
                  ? NetworkImage(currentUserPhoto)
                  : null,
              child: currentUserPhoto.isEmpty
                  ? Icon(Icons.person, color: Colors.white, size: 20)
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlayTab(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 178, 20, 96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuthUserStreamWidget(
              builder: (context) => _buildProfileCard(context)),
          const SizedBox(height: 18),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.flash_on_rounded,
                    size: 14, color: theme.primary),
              ),
              const SizedBox(width: 8),
              Text(
                'Quick actions',
                style: TextStyle(
                  color: theme.secondaryText,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildQuickActions(context),
        ],
      ),
    );
  }

  Widget _buildScheduleTab(BuildContext context) {
    return CalendarInsyteWidget(
        communityRef: widget.communityRef, isTab: true);
  }

  Widget _buildLockerTab(BuildContext context) {
    return const AvatarSelctionWidget(isTab: true);
  }

  Widget _buildCareerTab(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 142),
      child: LeaderboardWidget(),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final xp = valueOrDefault<int>(currentUserDocument?.xp, 0);
    final level = valueOrDefault<int>(currentUserDocument?.level, 1);
    final rank = valueOrDefault<String>(currentUserDocument?.rank, 'Beginner');
    final progress = ((xp % 1000) / 1000).clamp(0.0, 1.0);
    final xpToNext = 1000 - (xp % 1000);
    final palette = xp > 5000
        ? subjectPalette('math')
        : xp > 2000
            ? subjectPalette('ict')
            : subjectPalette('german');

    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [theme.primary, theme.secondary],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'AI READY',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 10,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Icon(Icons.stars_rounded,
                      color: palette.primary, size: 18),
                  const SizedBox(width: 4),
                  Text('$xp XP',
                      style: TextStyle(
                        color: palette.primary,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      )),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Level $level',
                      style: TextStyle(
                        color: theme.primaryText,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                      )),
                  const SizedBox(height: 2),
                  Text(rank,
                      style: TextStyle(
                        color: theme.secondaryText,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      )),
                ],
              ),
              const Spacer(),
              // Circular progress ring
              SizedBox(
                width: 56,
                height: 56,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 5,
                      backgroundColor: theme.alternate,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(palette.primary),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: palette.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: theme.alternate.withValues(alpha: 0.3),
              valueColor: AlwaysStoppedAnimation<Color>(palette.primary),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$xpToNext XP to the next level',
            style: TextStyle(
              color: theme.secondaryText,
              fontSize: 12,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 320.ms).slideY(begin: 0.05, end: 0);
  }

  Widget _buildQuickActions(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: MediaQuery.sizeOf(context).width > 620 ? 4 : 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.18,
      children: [
        _buildActionCard(
          context,
          'Lessons',
          Icons.auto_stories_rounded,
          theme.primary,
          () => context.pushNamed(
            LessonsWidget.routeName,
            queryParameters: {
              'communityRef': serializeParam(
                  widget.communityRef, ParamType.DocumentReference)
            }.withoutNulls,
          ),
        ),
        _buildActionCard(
          context,
          'Tasks',
          Icons.assignment_rounded,
          theme.info,
          () => context.pushNamed(
            TasksWidget.routeName,
            queryParameters: {
              'communityRef': serializeParam(
                  widget.communityRef, ParamType.DocumentReference)
            }.withoutNulls,
          ),
        ),
        _buildActionCard(
          context,
          'Chat',
          Icons.chat_bubble_rounded,
          theme.success,
          () => context.pushNamed(
            MediaWidget.routeName,
            queryParameters: {
              'communityRef': serializeParam(
                  widget.communityRef, ParamType.DocumentReference)
            }.withoutNulls,
          ),
        ),
        _buildActionCard(
          context,
          'Help',
          Icons.help_rounded,
          theme.warning,
          () => context.pushNamed(
            MostAskedQuestionsWidget.routeName,
            queryParameters: {
              'communityRef': serializeParam(
                  widget.communityRef, ParamType.DocumentReference)
            }.withoutNulls,
          ),
        ),
      ],
    ).animate().fadeIn(delay: 120.ms);
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    final theme = FlutterFlowTheme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: GlassCard(
        borderRadius: 16,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color.withValues(alpha: 0.2),
                    color.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const Spacer(),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: theme.primaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AIChatSheet extends StatefulWidget {
  const _AIChatSheet({this.communityRef});

  final DocumentReference? communityRef;

  @override
  State<_AIChatSheet> createState() => _AIChatSheetState();
}

class _AIChatSheetState extends State<_AIChatSheet> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> _messages = [];
  bool _isThinking = true;
  bool _initialized = false;
  ChatSession? _chat;

  @override
  void initState() {
    super.initState();
    _initializeAi();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _initializeAi() async {
    final lessons = await _loadLessons();
    final tasks = await _loadTasks();
    final xp = valueOrDefault<int>(currentUserDocument?.xp, 0);
    final rank = valueOrDefault<String>(currentUserDocument?.rank, 'Beginner');
    final level = valueOrDefault<int>(currentUserDocument?.level, 1);
    final name = currentUserDisplayName;

    if (!mounted) return;

    if (!AiConfig.hasApiKey) {
      setState(() {
        _messages.add({
          'role': 'ai',
          'content': 'Hi! I\'m your Insyte study assistant. To activate me, '
              'your teacher needs to set up the Gemini API key and run the app with:\n\n'
              '`flutter run --dart-define=GEMINI_API_KEY=your_key_here`',
        });
        _isThinking = false;
        _initialized = true;
      });
      return;
    }

    try {
      final service = AiService(apiKey: AiConfig.geminiApiKey!);
      final context = StudentContext(
        xp: xp,
        rank: rank,
        level: level,
        lessons: lessons,
        tasks: tasks,
        displayName: name,
      );
      _chat = service.createSession(context);

      setState(() {
        _messages.add({
          'role': 'ai',
          'content': _buildGreeting(name, lessons, tasks),
        });
        _isThinking = false;
        _initialized = true;
      });
    } catch (e) {
      setState(() {
        _messages.add({
          'role': 'ai',
          'content': 'Sorry, I ran into an issue starting up. '
              'Please check that the Gemini API key is correct.',
        });
        _isThinking = false;
        _initialized = true;
      });
    }
  }

  String _buildGreeting(
      String name, List<String> lessons, List<String> tasks) {
    final greeting = name.isNotEmpty ? 'Hi $name! 👋' : 'Hi there! 👋';
    final hasContent = lessons.isNotEmpty || tasks.isNotEmpty;
    return hasContent
        ? '$greeting I\'m your Insyte study assistant. I can help you with '
            'your lessons, tasks, and progress. What would you like to work on?'
        : '$greeting I\'m your Insyte study assistant. '
            'Ask me about your lessons, tasks, or anything you\'re studying!';
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _isThinking || _chat == null) return;

    setState(() {
      _messages.add({'role': 'user', 'content': text});
      _controller.clear();
      _isThinking = true;
    });
    _scrollToBottom();

    try {
      final response = await _chat!.sendMessage(Content.text(text));
      if (!mounted) return;
      setState(() {
        _messages.add({
          'role': 'ai',
          'content': response.text ?? 'I\'m not sure how to answer that.',
        });
        _isThinking = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messages.add({
          'role': 'ai',
          'content': 'Sorry, I had trouble responding. Please try again.',
        });
        _isThinking = false;
      });
    }
    _scrollToBottom();
  }

  Future<List<String>> _loadLessons() async {
    try {
      final communityRef = widget.communityRef;
      final records = await queryLessonsRecordOnce(
        queryBuilder: communityRef == null
            ? null
            : (q) => q.where('Community', isEqualTo: communityRef),
        limit: 8,
      );
      return records
          .map((lesson) => lesson.lessonName)
          .where((title) => title.trim().isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<List<String>> _loadTasks() async {
    try {
      final communityRef = widget.communityRef;
      final records = await queryTasksRecordOnce(
        queryBuilder: communityRef == null
            ? null
            : (q) => q.where('Community', isEqualTo: communityRef),
        limit: 8,
      );
      return records
          .map((task) => task.taskName)
          .where((title) => title.trim().isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 80), () {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          height: MediaQuery.sizeOf(context).height * 0.82,
          decoration: BoxDecoration(
            color: theme.primaryBackground.withValues(alpha: 0.96),
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
              top: BorderSide(
                  color: theme.alternate.withValues(alpha: 0.35)),
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: theme.alternate,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 12, 12),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: theme.primary.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.auto_awesome_rounded,
                          color: theme.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Insyte AI',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                                color: theme.primaryText,
                              )),
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: theme.success,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text('Study assistant',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: theme.success)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close_rounded,
                          color: theme.primaryText),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Expanded(child: _buildMessageList(context)),
              _buildAIComposer(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageList(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
      itemCount: _messages.length + (_isThinking ? 1 : 0),
      itemBuilder: (context, index) {
        if (_isThinking && index == _messages.length) {
          return _buildBubble(context, 'Thinking...', false, theme);
        }
        final message = _messages[index];
        return _buildBubble(
          context,
          message['content']!,
          message['role'] == 'user',
          theme,
        );
      },
    );
  }

  Widget _buildBubble(
    BuildContext context,
    String text,
    bool isUser,
    FlutterFlowTheme theme,
  ) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(isUser ? 16 : 4),
              bottomRight: Radius.circular(isUser ? 4 : 16),
            ),
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: isUser
                      ? LinearGradient(
                          colors: [
                            theme.primary,
                            theme.primary.withValues(alpha: 0.85),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : LinearGradient(
                          colors: [
                            theme.secondaryBackground.withValues(alpha: 0.9),
                            theme.secondaryBackground.withValues(alpha: 0.8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                  border: Border.all(
                    color: isUser
                        ? Colors.white.withValues(alpha: 0.15)
                        : theme.alternate.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.36,
                    color: isUser ? Colors.white : theme.primaryText,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 180.ms).slideY(begin: 0.04, end: 0);
  }

  Widget _buildAIComposer(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          MediaQuery.viewInsetsOf(context).bottom + 14,
        ),
        decoration: BoxDecoration(
          color: theme.primaryBackground,
          border: Border(
            top: BorderSide(
                color: theme.alternate.withValues(alpha: 0.25)),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: theme.secondaryBackground,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      color: theme.alternate.withValues(alpha: 0.2)),
                ),
                child: TextField(
                  controller: _controller,
                  enabled: !_isThinking,
                  onSubmitted: (_) => _sendMessage(),
                  style: TextStyle(fontSize: 15, color: theme.primaryText),
                  decoration: InputDecoration(
                    hintText: 'Ask about tasks, lessons, ranks...',
                    hintStyle: TextStyle(
                        fontSize: 15, color: theme.secondaryText),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_isThinking ? theme.alternate : theme.primary, theme.secondary],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: _isThinking ? null : _sendMessage,
                  child: Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    child: Icon(Icons.send_rounded,
                        color: _isThinking ? Colors.grey : Colors.white,
                        size: 22),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
