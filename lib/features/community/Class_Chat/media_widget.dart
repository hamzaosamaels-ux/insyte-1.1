import 'dart:ui' as ui;

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import '/features/learning/shared/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'media_model.dart';
export 'media_model.dart';

class MediaWidget extends StatefulWidget {
  const MediaWidget({
    super.key,
    this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'Media';
  static String routePath = '/media';

  @override
  State<MediaWidget> createState() => _MediaWidgetState();
}

class _MediaWidgetState extends State<MediaWidget> {
  late MediaModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final List<_ChatMessage> _localMessages = [];
  bool _chatOffline = false;

  CollectionReference<Map<String, dynamic>> get _messagesRef {
    final communityRef = widget.communityRef;
    if (communityRef != null) {
      return communityRef.collection('messages');
    }
    return FirebaseFirestore.instance.collection('demo_messages');
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MediaModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _model.messageController.text.trim();
    if (text.isEmpty) return;

    final localMessage = _ChatMessage(
      text: text,
      senderName: currentUserDisplayName.isNotEmpty
          ? currentUserDisplayName
          : 'You',
      senderUid: currentUserUid.isNotEmpty ? currentUserUid : 'local-user',
      isTeacher: valueOrDefault<bool>(currentUserDocument?.teacher, false),
      createdAt: DateTime.now(),
    );

    setState(() => _localMessages.add(localMessage));
    _model.messageController.clear();
    _model.messageFocusNode.requestFocus();

    try {
      await _messagesRef.add({
        'text': text,
        'sender_uid': currentUserUid,
        'sender_name': currentUserDisplayName.isNotEmpty
            ? currentUserDisplayName
            : currentUserEmail,
        'sender_photo': currentUserPhoto,
        'is_teacher': valueOrDefault<bool>(currentUserDocument?.teacher, false),
        'created_at': FieldValue.serverTimestamp(),
      });
    } catch (_) {
      if (mounted) setState(() => _chatOffline = true);
    }

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!_model.chatScrollController.hasClients) return;
      _model.chatScrollController.animateTo(
        _model.chatScrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        body: Column(
          children: [
            _buildGradientHeader(context, theme),
            _buildRoomHeader(context),
            Expanded(child: _buildMessages(context)),
          ],
        ),
        bottomNavigationBar: _buildBottomNav(context),
      ),
    );
  }

  Widget _buildGradientHeader(BuildContext context, FlutterFlowTheme theme) {
    return Container(
      width: double.infinity,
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
          padding: const EdgeInsets.fromLTRB(4, 4, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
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
                          onPressed: () => context.safePop(),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.forum_rounded,
                            color: Colors.white, size: 14),
                        const SizedBox(width: 4),
                        const Text('Live',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Class Chat',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 2),
                    Text('Ask, answer, share progress',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildRoomHeader(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: GlassCard(
        borderRadius: 12,
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: theme.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.question_answer_rounded,
                  color: theme.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Need help?',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: theme.primaryText)),
                  const SizedBox(height: 2),
                  Text('Check the FAQ for common answers',
                      style: TextStyle(
                          fontSize: 12, color: theme.secondaryText)),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.arrow_forward_rounded,
                  color: theme.primary, size: 20),
              onPressed: () => context.pushNamed(
                MostAskedQuestionsWidget.routeName,
                queryParameters: {
                  'communityRef':
                      serializeParam(widget.communityRef, ParamType.DocumentReference)
                }.withoutNulls,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: -0.05, end: 0);
  }

  Widget _buildMessages(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _messagesRef.orderBy('created_at').limit(80).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          if (!_chatOffline) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) setState(() => _chatOffline = true);
            });
          }
          return Column(
            children: [
              Expanded(
                  child: _buildMessageList(context, _fallbackMessages(context))),
              _buildComposer(context),
            ],
          );
        }

        if (!snapshot.hasData) {
          return Column(
            children: [
              const Expanded(child: Center(child: CircularProgressIndicator())),
              _buildComposer(context),
            ],
          );
        }

        final messages = snapshot.data!.docs
            .map((doc) => _ChatMessage.fromData(doc.data()))
            .toList();
        final visibleMessages = [
          ...(messages.isEmpty ? _demoMessages(context) : messages),
          ..._localMessages,
        ];

        return Column(
          children: [
            Expanded(child: _buildMessageList(context, visibleMessages)),
            _buildComposer(context),
          ],
        );
      },
    );
  }

  Widget _buildMessageList(BuildContext context, List<_ChatMessage> messages) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());

    return Stack(
      children: [
        ListView.builder(
          controller: _model.chatScrollController,
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];
            return _buildMessageBubble(context, message)
                .animate()
                .fadeIn(duration: 220.ms)
                .slideY(begin: 0.04, end: 0);
          },
        ),
        if (_chatOffline)
          Positioned(
            left: 20,
            right: 20,
            bottom: 8,
            child: _buildOfflinePill(context),
          ),
      ],
    );
  }

  Widget _buildMessageBubble(BuildContext context, _ChatMessage message) {
    final theme = FlutterFlowTheme.of(context);
    final isMine =
        message.senderUid == currentUserUid && currentUserUid.isNotEmpty;

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(isMine ? 16 : 4),
              bottomRight: Radius.circular(isMine ? 4 : 16),
            ),
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: isMine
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
                    color: isMine
                        ? Colors.white.withValues(alpha: 0.15)
                        : theme.alternate.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isMine)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              message.senderName,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: message.isTeacher
                                    ? theme.primary
                                    : theme.secondaryText,
                              ),
                            ),
                            if (message.isTeacher) ...[
                              const SizedBox(width: 4),
                              Icon(Icons.school_rounded,
                                  color: theme.primary, size: 13),
                            ],
                          ],
                        ),
                      ),
                    Text(
                      message.text,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.35,
                        color: isMine ? Colors.white : theme.primaryText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      message.timeLabel,
                      style: TextStyle(
                        fontSize: 11,
                        color: isMine
                            ? Colors.white.withValues(alpha: 0.65)
                            : theme.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildComposer(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return SafeArea(
      top: false,
      child: ClipRect(
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: theme.primaryBackground.withValues(alpha: 0.88),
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
                      controller: _model.messageController,
                      focusNode: _model.messageFocusNode,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      style: TextStyle(
                          fontSize: 15, color: theme.primaryText),
                      decoration: InputDecoration(
                        hintText: 'Message your class...',
                        hintStyle: TextStyle(
                            fontSize: 15, color: theme.secondaryText),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [theme.primary, theme.secondary],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: theme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: _sendMessage,
                      child: Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        child: const Icon(Icons.send_rounded,
                            color: Colors.white, size: 22),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOfflinePill(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: theme.secondaryBackground.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(999),
              border:
                  Border.all(color: theme.primary.withValues(alpha: 0.28)),
            ),
            child: Text(
              'Preview chat active',
              style: TextStyle(
                fontSize: 11,
                color: theme.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<_ChatMessage> _demoMessages(BuildContext context) => [
        _ChatMessage(
          text:
              'Welcome to the class chat. Drop questions here as you study.',
          senderName: 'Ms. Rivera',
          senderUid: 'demo-teacher',
          isTeacher: true,
          createdAt: DateTime.now().subtract(const Duration(minutes: 12)),
        ),
        _ChatMessage(
          text: 'Can someone explain the assignment steps?',
          senderName: 'Maya',
          senderUid: 'demo-maya',
          isTeacher: false,
          createdAt: DateTime.now().subtract(const Duration(minutes: 8)),
        ),
        _ChatMessage(
          text:
              'Yes. Read the lesson, upload your draft, then submit the quiz.',
          senderName: currentUserDisplayName.isNotEmpty
              ? currentUserDisplayName
              : 'You',
          senderUid: currentUserUid,
          isTeacher:
              valueOrDefault<bool>(currentUserDocument?.teacher, false),
          createdAt: DateTime.now().subtract(const Duration(minutes: 4)),
        ),
      ];

  List<_ChatMessage> _fallbackMessages(BuildContext context) => [
        ..._demoMessages(context),
        ..._localMessages,
      ];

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
                  if (valueOrDefault<bool>(
                      currentUserDocument?.teacher, false)) {
                    context.goNamed(TeacherHomeWidget.routeName,
                        queryParameters: {
                          'communityRef': serializeParam(widget.communityRef,
                              ParamType.DocumentReference)
                        }.withoutNulls);
                  } else {
                    context.goNamed(StudentHomeWidget.routeName,
                        queryParameters: {
                          'communityRef': serializeParam(widget.communityRef,
                              ParamType.DocumentReference)
                        }.withoutNulls);
                  }
                }),
                _buildNavItem(Icons.play_lesson_rounded, false, () =>
                    context.pushNamed(LessonsWidget.routeName,
                        queryParameters: {
                          'communityRef': serializeParam(widget.communityRef,
                              ParamType.DocumentReference)
                        }.withoutNulls)),
                _buildNavItem(Icons.assignment_rounded, false, () =>
                    context.pushNamed(TasksWidget.routeName,
                        queryParameters: {
                          'communityRef': serializeParam(widget.communityRef,
                              ParamType.DocumentReference)
                        }.withoutNulls)),
                _buildNavItem(Icons.chat_rounded, true, () {}),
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
              color: isActive ? theme.primary : theme.secondaryText,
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

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.senderName,
    required this.senderUid,
    required this.isTeacher,
    required this.createdAt,
  });

  final String text;
  final String senderName;
  final String senderUid;
  final bool isTeacher;
  final DateTime createdAt;

  String get timeLabel {
    final minutes = DateTime.now().difference(createdAt).inMinutes;
    if (minutes < 1) return 'Just now';
    if (minutes < 60) return '${minutes}m ago';
    return DateFormat.Hm().format(createdAt);
  }

  factory _ChatMessage.fromData(Map<String, dynamic> data) {
    final timestamp = data['created_at'];
    return _ChatMessage(
      text: valueOrDefault<String>(data['text'] as String?, ''),
      senderName:
          valueOrDefault<String>(data['sender_name'] as String?, 'Classmate'),
      senderUid: valueOrDefault<String>(data['sender_uid'] as String?, ''),
      isTeacher: valueOrDefault<bool>(data['is_teacher'] as bool?, false),
      createdAt: timestamp is Timestamp ? timestamp.toDate() : DateTime.now(),
    );
  }
}
