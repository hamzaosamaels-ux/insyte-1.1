import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/shared/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'most_asked_questions_model.dart';
export 'most_asked_questions_model.dart';

class MostAskedQuestionsWidget extends StatefulWidget {
  const MostAskedQuestionsWidget({
    super.key,
    this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'most_asked_questions';
  static String routePath = '/mostAskedQuestions';

  @override
  State<MostAskedQuestionsWidget> createState() =>
      _MostAskedQuestionsWidgetState();
}

class _MostAskedQuestionsWidgetState extends State<MostAskedQuestionsWidget> {
  late MostAskedQuestionsModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MostAskedQuestionsModel());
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
    final theme = FlutterFlowTheme.of(context);
    
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: theme.primary,
          automaticallyImplyLeading: false,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
            onPressed: () => context.pop(),
          ),
          title: Text(
            'Q & A',
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: false,
        ),
        body: Column(
          children: [
            _buildSearchAndFilter(context),
            Expanded(
              child: _buildQuestionsList(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndFilter(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: TextFormField(
              controller: _model.textController,
              focusNode: _model.textFieldFocusNode,
              decoration: InputDecoration(
                hintText: 'Search questions...',
                hintStyle: theme.typography.labelSmall,
                prefixIcon: Icon(Icons.search_rounded, color: theme.primary),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: theme.secondaryBackground,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: FlutterFlowDropDown<String>(
                    controller: _model.dropDownValueController ??= FormFieldController<String>(_model.dropDownValue ??= ''),
                    options: subjectList,
                    optionLabels: subjectLabels,
                    onChanged: (val) => setState(() => _model.dropDownValue = val),
                    width: double.infinity,
                    height: 45,
                    textStyle: theme.typography.bodyMedium,
                    hintText: 'Filter by Subject',
                    icon: Icon(Icons.keyboard_arrow_down_rounded, color: theme.secondaryText),
                    elevation: 2,
                    borderColor: Colors.transparent,
                    borderWidth: 0,
                    borderRadius: 12,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    hidesUnderline: true,
                  ),
                ),
              ),
            ],
          ),
        ],
      ).animate().fadeIn(duration: 400.ms),
    );
  }

  Widget _buildQuestionsList(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final questions = [
      {'q': 'How to get the third angle in an isosceles triangle?', 'a': 'Answered by Mr Mohamed', 'subject': 'Math'},
      {'q': 'What is the powerhouse of the cell?', 'a': 'Answered by Miss Rania', 'subject': 'Science'},
      {'q': 'Rules of past simple', 'a': 'Answered by Miss Rasha', 'subject': 'English'},
      {'q': 'Inner vs Outer Conflict', 'a': 'Answered by Mr Youssef', 'subject': 'English'},
      {'q': 'What are the Spelling bee words?', 'a': 'Answered by Mr Ahmed', 'subject': 'English'},
    ];

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
      itemCount: questions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final item = questions[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: theme.alternate.withValues(alpha: 0.1)),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: theme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.help_center_rounded, color: theme.primary, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['q']!, style: theme.typography.bodyLarge.copyWith(fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(item['a']!, style: theme.typography.labelSmall),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.grey),
            ],
          ),
        ).animate().fadeIn(delay: (index * 50).ms).slideY(begin: 0.1, end: 0);
      },
    );
  }
}
