import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'leaderboard_model.dart';
export 'leaderboard_model.dart';

class LeaderboardWidget extends StatefulWidget {
  const LeaderboardWidget({super.key});

  @override
  State<LeaderboardWidget> createState() => _LeaderboardWidgetState();
}

class _LeaderboardWidgetState extends State<LeaderboardWidget> {
  late LeaderboardModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LeaderboardModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return FutureBuilder<List<UsersRecord>>(
      future: queryUsersRecordOnce(
        queryBuilder: (q) => q.orderBy('xp', descending: true).limit(20),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final users = snapshot.data!
            .where((user) => user.displayName.trim().isNotEmpty)
            .map(_RankPerson.fromUser)
            .toList();
        final contenders = users.length >= 4 ? users : _demoContenders(users);

        return Container(
          color: theme.primaryBackground,
          child: Column(
            children: [
              _buildHeader(context, contenders),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                  itemCount: contenders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return _buildRankTile(
                      context,
                      contenders[index],
                      contenders,
                      index,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, List<_RankPerson> contenders) {
    final theme = FlutterFlowTheme.of(context);
    final topThree = contenders.take(3).toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        border: Border(
          bottom: BorderSide(color: theme.alternate.withValues(alpha: 0.22)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Leaderboard',
              style: theme.typography.headlineSmall
                  .copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text('Ranks are anonymous — see how close you are to the next rank',
              style: theme.typography.bodySmall
                  .copyWith(color: theme.secondaryText)),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (topThree.length > 1)
                Expanded(child: _buildPodiumUser(context, topThree[1], 2, 76)),
              if (topThree.isNotEmpty)
                Expanded(child: _buildPodiumUser(context, topThree[0], 1, 96)),
              if (topThree.length > 2)
                Expanded(child: _buildPodiumUser(context, topThree[2], 3, 68)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 320.ms);
  }

  static const _podiumTitles = ['Champion', 'Elite', 'Rising'];

  Widget _buildPodiumUser(
    BuildContext context,
    _RankPerson person,
    int rank,
    double avatarSize,
  ) {
    final theme = FlutterFlowTheme.of(context);
    final isChampion = rank == 1;
    final isMe = person.uid == currentUserUid && currentUserUid.isNotEmpty;
    final title = _podiumTitles[(rank - 1).clamp(0, 2)];

    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              width: avatarSize,
              height: avatarSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isMe
                    ? theme.primary.withValues(alpha: 0.22)
                    : theme.alternate.withValues(alpha: 0.3),
                border: Border.all(
                  color: isChampion ? theme.primary : theme.alternate,
                  width: isChampion ? 3 : 1,
                ),
              ),
              child: isMe && person.photoUrl.isNotEmpty
                  ? ClipOval(
                      child: Image.network(person.photoUrl, fit: BoxFit.cover),
                    )
                  : Icon(
                      isMe ? Icons.person_rounded : Icons.person_outline_rounded,
                      size: avatarSize * 0.45,
                      color: isChampion ? theme.primary : theme.secondaryText,
                    ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: isChampion ? theme.primary : theme.primaryBackground,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.alternate.withValues(alpha: 0.3)),
              ),
              child: Text(
                '#$rank',
                style: theme.typography.labelMedium.copyWith(
                  color: isChampion ? Colors.black : theme.primaryText,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          isMe ? 'You' : title,
          overflow: TextOverflow.ellipsis,
          style: theme.typography.bodyMedium.copyWith(
            fontWeight: FontWeight.w800,
            color: isMe ? theme.primary : theme.primaryText,
          ),
        ),
        Text('${person.xp} XP',
            style: theme.typography.labelSmall.copyWith(color: theme.primary)),
      ],
    ).animate().fadeIn(delay: (rank * 90).ms).scale(begin: const Offset(0.95, 0.95));
  }

  Widget _buildRankTile(
    BuildContext context,
    _RankPerson person,
    List<_RankPerson> contenders,
    int index,
  ) {
    final theme = FlutterFlowTheme.of(context);
    final rank = index + 1;
    final isMe = person.uid == currentUserUid && currentUserUid.isNotEmpty;
    final percent = (person.xp % 1000) / 1000;
    final gapText = _rankGapText(contenders, index);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isMe
            ? theme.primary.withValues(alpha: 0.12)
            : theme.secondaryBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isMe
              ? theme.primary.withValues(alpha: 0.65)
              : theme.alternate.withValues(alpha: 0.28),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 34,
            child: Text(
              '#$rank',
              style: theme.typography.titleSmall.copyWith(
                color: rank <= 3 ? theme.primary : theme.secondaryText,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isMe
                  ? theme.primary.withValues(alpha: 0.12)
                  : theme.alternate.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: isMe && person.photoUrl.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(person.photoUrl, fit: BoxFit.cover),
                  )
                : Icon(
                    isMe ? Icons.person_rounded : Icons.person_outline_rounded,
                    size: 24,
                    color: isMe ? theme.primary : theme.secondaryText,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        isMe ? 'You' : 'Player #$rank',
                        overflow: TextOverflow.ellipsis,
                        style: theme.typography.bodyLarge
                            .copyWith(
                              fontWeight: FontWeight.w800,
                              color: isMe ? theme.primary : theme.primaryText,
                            ),
                      ),
                    ),
                    if (isMe) ...[
                      const SizedBox(width: 6),
                      Icon(Icons.person_pin_circle_rounded,
                          size: 16, color: theme.primary),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    minHeight: 5,
                    value: percent,
                    backgroundColor: theme.alternate.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(theme.primary),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  gapText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typography.labelSmall.copyWith(
                    color: isMe ? theme.primary : theme.secondaryText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${person.xp}',
                style: theme.typography.titleMedium.copyWith(
                  color: theme.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(person.rank,
                  style: theme.typography.labelSmall
                      .copyWith(color: theme.secondaryText)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: (rank * 45).ms).slideX(begin: 0.04, end: 0);
  }

  String _rankGapText(List<_RankPerson> contenders, int index) {
    final person = contenders[index];
    if (contenders.length == 1) {
      return 'No nearby ranks yet';
    }

    if (index == 0) {
      final below = contenders[index + 1];
      return '${person.xp - below.xp} XP ahead of #${index + 2}';
    }

    final above = contenders[index - 1];
    final needed = (above.xp - person.xp) + 1;
    if (index == contenders.length - 1) {
      return '$needed XP needed to reach #$index';
    }

    final below = contenders[index + 1];
    return '$needed XP to reach #$index • ${person.xp - below.xp} XP above #${index + 2}';
  }

  List<_RankPerson> _demoContenders(List<_RankPerson> realUsers) {
    final demo = <_RankPerson>[
      const _RankPerson(
        uid: 'demo-1',
        name: '',
        rank: 'Master',
        xp: 4920,
        photoUrl: '',
      ),
      const _RankPerson(
        uid: 'demo-2',
        name: '',
        rank: 'Expert',
        xp: 4380,
        photoUrl: '',
      ),
      const _RankPerson(
        uid: 'demo-3',
        name: '',
        rank: 'Explorer',
        xp: 3915,
        photoUrl: '',
      ),
      const _RankPerson(
        uid: 'demo-4',
        name: '',
        rank: 'Rising',
        xp: 3560,
        photoUrl: '',
      ),
      const _RankPerson(
        uid: 'demo-5',
        name: '',
        rank: 'Builder',
        xp: 3185,
        photoUrl: '',
      ),
      const _RankPerson(
        uid: 'demo-6',
        name: '',
        rank: 'Beginner',
        xp: 2740,
        photoUrl: '',
      ),
    ];

    return [...realUsers, ...demo]
      ..sort((a, b) => b.xp.compareTo(a.xp));
  }
}

class _RankPerson {
  const _RankPerson({
    required this.uid,
    required this.name,
    required this.rank,
    required this.xp,
    required this.photoUrl,
  });

  final String uid;
  final String name;
  final String rank;
  final int xp;
  final String photoUrl;

  factory _RankPerson.fromUser(UsersRecord user) {
    return _RankPerson(
      uid: user.uid,
      name: user.displayName,
      rank: user.rank,
      xp: user.xp,
      photoUrl: user.photoUrl,
    );
  }
}
