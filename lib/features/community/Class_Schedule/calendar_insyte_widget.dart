import 'dart:ui' as ui;

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import '/features/learning/shared/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'calendar_insyte_model.dart';
export 'calendar_insyte_model.dart';

class CalendarInsyteWidget extends StatefulWidget {
  const CalendarInsyteWidget({
    super.key,
    this.communityRef,
    this.isTab = false,
  });

  final DocumentReference? communityRef;
  final bool isTab;

  static String routeName = 'calendar_insyte';
  static String routePath = '/calendarInsyte';

  @override
  State<CalendarInsyteWidget> createState() => _CalendarInsyteWidgetState();
}

class _CalendarInsyteWidgetState extends State<CalendarInsyteWidget>
    with TickerProviderStateMixin {
  late CalendarInsyteModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CalendarInsyteModel());

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.current = getCurrentTimestamp;
      _model.selected = getCurrentTimestamp;
      setState(() {});
    });
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    final content = StreamBuilder<List<CalendarmarksRecord>>(
      stream: queryCalendarmarksRecord(
        queryBuilder: (calendarmarksRecord) {
          var query = calendarmarksRecord
              .where('datekey',
                  isGreaterThan: functions.prevmonth(_model.current))
              .where('datekey',
                  isLessThan: functions.nextmonth(_model.current));
          if (widget.communityRef != null) {
            query = query.where('Community', isEqualTo: widget.communityRef);
          }
          return query;
        },
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final calendarMarks = snapshot.data!;

        return Column(
          children: [
            _buildCalendarSection(context, calendarMarks, theme),
            Expanded(
                child: _buildEventsList(context, calendarMarks, theme)),
          ],
        );
      },
    );

    if (widget.isTab) return content;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildGradientHeader(context, theme),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientHeader(
      BuildContext context, FlutterFlowTheme theme) {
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
          padding: const EdgeInsets.fromLTRB(4, 4, 20, 20),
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
                          icon: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 18),
                          onPressed: () => context.pop(),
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
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => context.pushNamed(
                        MakeEventWidget.routeName,
                        queryParameters: {
                          'communityRef': serializeParam(
                              widget.communityRef,
                              ParamType.DocumentReference)
                        }.withoutNulls,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.add_rounded,
                                color: Colors.white, size: 16),
                            const SizedBox(width: 2),
                            const Text('New',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text('Schedule',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildCalendarSection(BuildContext context,
      List<CalendarmarksRecord> marks, FlutterFlowTheme theme) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.primary.withValues(alpha: 0.04),
            theme.secondary.withValues(alpha: 0.02),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: BoxDecoration(
              color: theme.secondaryBackground.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color: theme.alternate.withValues(alpha: 0.15)),
            ),
            child: Column(
              children: [
                // Month navigation
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(Icons.chevron_left_rounded,
                          color: theme.primaryText),
                      onPressed: () => setState(
                          () => _model.current = functions.prevmonth(_model.current)),
                    ),
                    Text(
                      dateTimeFormat("MMMM yyyy", _model.current),
                      style: GoogleFonts.outfit(
                        color: theme.primaryText,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.chevron_right_rounded,
                          color: theme.primaryText),
                      onPressed: () => setState(
                          () => _model.current = functions.nextmonth(_model.current)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Day headers
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                      .map((d) => Text(d,
                          style: TextStyle(
                              color: theme.secondaryText,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)))
                      .toList(),
                ),
                const SizedBox(height: 8),
                // Calendar grid
                _buildCalendarGrid(context, marks, theme),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildCalendarGrid(BuildContext context,
      List<CalendarmarksRecord> marks, FlutterFlowTheme theme) {
    final days = functions.months(_model.current)?.toList() ?? [];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
      ),
      itemCount: days.length,
      itemBuilder: (context, index) {
        final day = days[index];
        final isSelected = dateTimeFormat("d/M/y", day) ==
            dateTimeFormat("d/M/y", _model.selected);
        final isToday = dateTimeFormat("d/M/y", day) ==
            dateTimeFormat("d/M/y", getCurrentTimestamp);
        final hasMark = marks.any((m) =>
            dateTimeFormat("d/M/y", m.datekey) ==
            dateTimeFormat("d/M/y", day));
        final isCurrentMonth =
            dateTimeFormat("MM", day) == dateTimeFormat("MM", _model.current);
        final dayNum = int.tryParse(dateTimeFormat("d", day)) ?? 0;

        return InkWell(
          onTap: () => setState(() => _model.selected = day),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? LinearGradient(
                      colors: [theme.primary, theme.secondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: isSelected
                  ? null
                  : isToday
                      ? theme.primary.withValues(alpha: 0.08)
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: theme.primary.withValues(alpha: 0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$dayNum',
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : isCurrentMonth
                            ? theme.primaryText
                            : theme.secondaryText.withValues(alpha: 0.4),
                    fontWeight:
                        isSelected || isToday ? FontWeight.bold : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
                if (hasMark && !isSelected)
                  Container(
                    margin: const EdgeInsets.only(top: 3),
                    height: 5,
                    width: 5,
                    decoration: BoxDecoration(
                      color: theme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                if (isSelected)
                  Container(
                    margin: const EdgeInsets.only(top: 3),
                    height: 5,
                    width: 5,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEventsList(BuildContext context,
      List<CalendarmarksRecord> marks, FlutterFlowTheme theme) {
    final events = marks
        .where((m) =>
            dateTimeFormat("d/M/y", m.datekey) ==
            dateTimeFormat("d/M/y", _model.selected))
        .toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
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
                child: Icon(Icons.event_rounded,
                    size: 16, color: theme.primary),
              ),
              const SizedBox(width: 10),
              Text(
                'Events for ${dateTimeFormat("MMMM d", _model.selected)}',
                style: GoogleFonts.outfit(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: theme.primaryText,
                ),
              ),
            ],
          ).animate().fadeIn(delay: 100.ms),
          const SizedBox(height: 16),
          if (events.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: theme.primary.withValues(alpha: 0.06),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.event_busy_rounded,
                          size: 36,
                          color: theme.primary.withValues(alpha: 0.3)),
                    ),
                    const SizedBox(height: 16),
                    Text('No events scheduled',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText)),
                    const SizedBox(height: 6),
                    Text('Tap + to create a new event',
                        style: TextStyle(
                            fontSize: 13, color: theme.secondaryText)),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: events.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final event = events[index];
                  return GlassCard(
                    borderRadius: 16,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 44,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [theme.primary, theme.secondary],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.title,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: theme.primaryText,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (event.note.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  event.note,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: theme.secondaryText,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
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
            ),
        ],
      ),
    );
  }
}
