import 'dart:ui' as ui;

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import '/index.dart';
import '/shared/constants.dart';
import '/features/learning/shared/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'publish_task_model.dart';
export 'publish_task_model.dart';

class PublishTaskWidget extends StatefulWidget {
  const PublishTaskWidget({
    super.key,
    this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'Publish_Task';
  static String routePath = '/publishTask';

  @override
  State<PublishTaskWidget> createState() => _PublishTaskWidgetState();
}

class _PublishTaskWidgetState extends State<PublishTaskWidget> {
  late PublishTaskModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PublishTaskModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();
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
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Enhanced Header with glass effect
                ClipRRect(
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: theme.secondaryBackground
                            .withValues(alpha: 0.8),
                        border: Border(
                          bottom: BorderSide(
                            color: theme.alternate.withValues(alpha: 0.15),
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  theme.primary.withValues(alpha: 0.1),
                                  theme.secondary.withValues(alpha: 0.05),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.close_rounded, size: 20),
                              onPressed: () => context.pop(),
                              color: theme.primaryText,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Create Assignment',
                              style: GoogleFonts.outfit(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: theme.primaryText,
                              ),
                            ),
                          ),
                          // Step indicator
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: theme.primary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Step ${_currentStep + 1}/3',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: theme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ).animate().fadeIn(duration: 200.ms),

                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Progress stepper
                        _buildProgressStepper(context),
                        const SizedBox(height: 24),

                        // Step 1: Basic Info
                        if (_currentStep == 0) ...[
                          _buildStepLabel(
                            context,
                            'Step 1',
                            'Basic Information',
                            Icons.info_rounded,
                          ),
                          const SizedBox(height: 16),
                          _buildSectionLabel(
                              context, 'Assignment Title', Icons.title_rounded),
                          const SizedBox(height: 8),
                          _buildTextField(
                            context,
                            controller: _model.textController1,
                            focusNode: _model.textFieldFocusNode1,
                            hint: 'e.g. Algebra Quiz Corrections',
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter a title';
                              }
                              if (value.trim().length < 3) {
                                return 'Title must be at least 3 characters';
                              }
                              return null;
                            },
                          ).animate().fadeIn(delay: 100.ms, duration: 300.ms),

                          const SizedBox(height: 20),

                          _buildSectionLabel(
                              context, 'Subject', Icons.book_rounded),
                          const SizedBox(height: 8),
                          _buildSubjectDropdown(context).animate().fadeIn(
                              delay: 150.ms, duration: 300.ms),

                          const SizedBox(height: 30),
                          _buildNavigationButtons(context),
                        ],

                        // Step 2: Description & Due Date
                        if (_currentStep == 1) ...[
                          _buildStepLabel(
                            context,
                            'Step 2',
                            'Details & Deadline',
                            Icons.description_rounded,
                          ),
                          const SizedBox(height: 16),
                          _buildSectionLabel(
                              context, 'Description', Icons.description_rounded),
                          const SizedBox(height: 8),
                          _buildTextField(
                            context,
                            controller: _model.textController2,
                            focusNode: _model.textFieldFocusNode2,
                            hint: 'Describe the assignment in detail...',
                            maxLines: 6,
                          ).animate().fadeIn(delay: 100.ms, duration: 300.ms),

                          const SizedBox(height: 20),

                          _buildSectionLabel(
                              context, 'Due Date', Icons.event_rounded),
                          const SizedBox(height: 8),
                          _buildDatePicker(context).animate().fadeIn(
                              delay: 200.ms, duration: 300.ms),

                          const SizedBox(height: 30),
                          _buildNavigationButtons(context),
                        ],

                        // Step 3: Attachment & Publish
                        if (_currentStep == 2) ...[
                          _buildStepLabel(
                            context,
                            'Step 3',
                            'Attachment & Publish',
                            Icons.publish_rounded,
                          ),
                          const SizedBox(height: 16),
                          _buildSectionLabel(
                              context, 'Attachment', Icons.attach_file_rounded),
                          const SizedBox(height: 8),
                          _buildFileUploader(context).animate().fadeIn(
                              delay: 100.ms, duration: 300.ms),

                          const SizedBox(height: 32),

                          // Summary card
                          _buildSummaryCard(context),

                          const SizedBox(height: 20),

                          // Publish button
                          _buildPublishButton(context),

                          const SizedBox(height: 30),
                        ],
                      ],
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

  Widget _buildProgressStepper(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final steps = ['Info', 'Details', 'Publish'];

    return Row(
      children: List.generate(steps.length, (index) {
        final isActive = index == _currentStep;
        final isCompleted = index < _currentStep;

        return Expanded(
          child: GestureDetector(
            onTap: index <= _currentStep
                ? () => setState(() => _currentStep = index)
                : null,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  // Step circle
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted
                          ? Colors.green
                          : isActive
                              ? theme.primary
                              : theme.alternate,
                      boxShadow: isActive
                          ? [
                              BoxShadow(
                                color: theme.primary.withValues(alpha: 0.3),
                                blurRadius: 8,
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: isCompleted
                          ? const Icon(Icons.check_rounded,
                              color: Colors.white, size: 18)
                          : Text(
                              '${index + 1}',
                              style: TextStyle(
                                color: isActive
                                    ? Colors.white
                                    : theme.secondaryText,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                    ),
                  ),
                  // Connector line
                  if (index < steps.length - 1)
                    Expanded(
                      child: Container(
                        height: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: index < _currentStep
                              ? Colors.green
                              : theme.alternate,
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildStepLabel(
      BuildContext context, String step, String title, IconData icon) {
    final theme = FlutterFlowTheme.of(context);
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.primary.withValues(alpha: 0.1),
                theme.secondary.withValues(alpha: 0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: theme.primary),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              step,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: theme.primary,
                letterSpacing: 1,
              ),
            ),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.primaryText,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionLabel(
      BuildContext context, String label, IconData icon) {
    final theme = FlutterFlowTheme.of(context);
    return Row(
      children: [
        Icon(icon, size: 16, color: theme.primary),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: theme.primaryText,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    TextEditingController? controller,
    FocusNode? focusNode,
    required String hint,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    final theme = FlutterFlowTheme.of(context);
    return GlassCard(
      borderRadius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: theme.labelMedium,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        ),
        style: TextStyle(fontSize: 16, color: theme.primaryText),
        validator: validator,
      ),
    );
  }

  Widget _buildSubjectDropdown(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return GlassCard(
      borderRadius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FlutterFlowDropDown<String>(
        controller: _model.dropDownValueController ??=
            FormFieldController<String>(null),
        options: subjectList,
        optionLabels: subjectLabels,
        onChanged: (val) => safeSetState(
            () => _model.dropDownValue = val),
        width: double.infinity,
        height: 50,
        textStyle: TextStyle(fontSize: 16, color: theme.primaryText),
        hintText: 'Select a subject',
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: theme.secondaryText,
          size: 24,
        ),
        elevation: 2,
        borderColor: Colors.transparent,
        borderWidth: 0,
        borderRadius: 12,
        margin: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
        hidesUnderline: true,
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return GlassCard(
      borderRadius: 14,
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: () => _pickDate(context),
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 18, vertical: 14),
          child: Row(
            children: [
              Icon(Icons.calendar_month_rounded,
                  color: theme.primary, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      _model.datePicked != null
                          ? dateTimeFormat(
                              "EEE, MMM d, y",
                              _model.datePicked)
                          : 'Select due date',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                            _model.datePicked != null
                                ? FontWeight.w600
                                : FontWeight.normal,
                        color: theme.primaryText,
                      ),
                    ),
                    if (_model.datePicked != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        _model.datePicked!
                                .isBefore(DateTime.now())
                            ? 'This date has passed'
                            : '${_model.datePicked!.difference(DateTime.now()).inDays + 1} days from now',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.secondaryText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (_model.datePicked != null)
                IconButton(
                  icon: Icon(Icons.clear_rounded,
                      size: 18, color: theme.secondaryText),
                  onPressed: () {
                    setState(() {
                      _model.datePicked = null;
                    });
                  },
                ),
              Icon(Icons.chevron_right_rounded,
                  color: theme.secondaryText, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFileUploader(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final hasFile = _model.uploadedFileUrl_uploadData05.isNotEmpty;

    return GlassCard(
      borderRadius: 14,
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: _pickFile,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: hasFile
              ? Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.picture_as_pdf_rounded,
                          color: Colors.red, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (_model.uploadedLocalFile_uploadData05.name ?? '').isNotEmpty
                                ? (_model.uploadedLocalFile_uploadData05.name ?? '')
                                : 'File attached',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: theme.primaryText,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Tap to change file',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close_rounded,
                          size: 18, color: theme.secondaryText),
                      onPressed: () {
                        setState(() {
                          _model.uploadedFileUrl_uploadData05 = '';
                          _model.uploadedLocalFile_uploadData05 = FFUploadedFile(
                              bytes: Uint8List.fromList([]), originalFilename: '');
                        });
                      },
                    ),
                  ],
                )
              : Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: theme.primary.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.upload_file_rounded,
                          color: theme.primary, size: 28),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Tap to upload a file',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: theme.primaryText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'PDF, DOC, or image files',
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.secondaryText,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final hasTitle = (_model.textController1?.text ?? '').isNotEmpty;
    final hasDescription = (_model.textController2?.text ?? '').isNotEmpty;
    final hasSubject = _model.dropDownValue != null;
    final hasDate = _model.datePicked != null;
    final hasFile = _model.uploadedFileUrl_uploadData05.isNotEmpty;

    return GlassCard(
      borderRadius: 14,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.summarize_rounded, size: 16, color: theme.primary),
              const SizedBox(width: 8),
              Text(
                'Summary',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: theme.primaryText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSummaryRow(context, 'Title', hasTitle ? (_model.textController1?.text ?? '') : 'Not set', hasTitle),
          _buildSummaryRow(context, 'Subject', hasSubject ? (_model.dropDownValue ?? '') : 'Not set', hasSubject),
          _buildSummaryRow(context, 'Description', hasDescription ? '${_model.textController2?.text.substring(0, _model.textController2!.text.length.clamp(0, 50))}...' : 'Not set', hasDescription),
          _buildSummaryRow(context, 'Due Date', hasDate ? dateTimeFormat("MMM d, y", _model.datePicked!) : 'Not set', hasDate),
          _buildSummaryRow(context, 'File', hasFile ? 'Attached' : 'None', hasFile),
        ],
      ),
    ).animate().fadeIn(delay: 150.ms, duration: 300.ms);
  }

  Widget _buildSummaryRow(BuildContext context, String label, String value, bool isSet) {
    final theme = FlutterFlowTheme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            isSet ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
            size: 14,
            color: isSet ? Colors.green : theme.secondaryText,
          ),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: theme.secondaryText,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                color: isSet ? theme.primaryText : theme.secondaryText,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final isLastStep = _currentStep == 2;
    final isFirstStep = _currentStep == 0;

    return Row(
      children: [
        if (!isFirstStep)
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: theme.alternate),
              ),
              child: TextButton(
                onPressed: () => setState(() => _currentStep--),
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_back_rounded,
                        size: 18, color: theme.primaryText),
                    const SizedBox(width: 8),
                    Text(
                      'Back',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (!isFirstStep) const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                colors: [theme.primary, theme.secondary],
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.primary.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: isLastStep
                  ? _publishTask
                  : () => setState(() => _currentStep++),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isLastStep ? 'Publish Assignment' : 'Next',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isLastStep ? Icons.publish_rounded : Icons.arrow_forward_rounded,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPublishButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).primary,
            FlutterFlowTheme.of(context).secondary,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: FlutterFlowTheme.of(context).primary.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _publishTask,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
          textStyle: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.publish_rounded, size: 22),
            const SizedBox(width: 8),
            const Text('Publish Assignment'),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 350.ms).slideY(begin: 0.05, end: 0);
  }

  Future<void> _pickDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: _model.datePicked ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        final theme = FlutterFlowTheme.of(context);
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: theme.primary,
              onPrimary: Colors.white,
              surface: theme.secondaryBackground,
              onSurface: theme.primaryText,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) {
      setState(() {
        _model.datePicked = DateTime(date.year, date.month, date.day);
      });
    }
  }

  Future<void> _pickFile() async {
    final selectedFiles = await selectFiles(multiFile: false);
    if (selectedFiles == null || selectedFiles.isEmpty) return;

    setState(() => _model.isDataUploading_uploadData05 = true);

    try {
      final file = selectedFiles.first;
      _model.uploadedLocalFile_uploadData05 = FFUploadedFile(
        name: file.storagePath.split('/').last,
        bytes: file.bytes,
        originalFilename: file.originalFilename,
      );

      final url = await uploadData(file.storagePath, file.bytes);
      if (url != null) {
        _model.uploadedFileUrl_uploadData05 = url;
      }
    } finally {
      setState(() => _model.isDataUploading_uploadData05 = false);
    }
  }

  Future<void> _publishTask() async {
    final theme = FlutterFlowTheme.of(context);

    // Validate form
    if (!(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.error_outline_rounded, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text('Please fix the highlighted fields'),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    if (_model.dropDownValue == null || _model.dropDownValue!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.error_outline_rounded, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text('Please select a subject'),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    // Show loading overlay
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final uploadedUrl = _model.uploadedFileUrl_uploadData05.isNotEmpty
          ? _model.uploadedFileUrl_uploadData05
          : null;

      final taskDocRef = TaskRecord.createDoc(widget.communityRef!);
      await taskDocRef.set(createTaskRecordData(
        taskName: _model.textController1!.text.trim(),
        taskContent: _model.textController2!.text.trim(),
        dueDate: _model.datePicked,
        subject: _model.dropDownValue,
        teacher: currentUserDisplayName,
        postTime: getCurrentTimestamp,
        community: widget.communityRef,
      ));

      if (uploadedUrl != null) {
        await taskDocRef.update({
          'File': FieldValue.arrayUnion([uploadedUrl])
        });
      }

      if (_model.datePicked != null) {
        await CalendarmarksRecord.collection
            .doc()
            .set(createCalendarmarksRecordData(
              datekey: _model.datePicked,
              note: _model.textController2!.text.trim(),
              title: _model.textController1!.text.trim(),
              subject: _model.dropDownValue,
              marker: currentUserReference,
              community: widget.communityRef,
            ));
      }

      if (context.mounted) {
        Navigator.pop(context); // remove loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle_rounded,
                    color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Assignment published successfully!'),
              ],
            ),
            backgroundColor: Colors.green.shade600,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            duration: const Duration(seconds: 2),
          ),
        );

        context.pushNamed(
          TasksWidget.routeName,
          queryParameters: {
            'communityRef': serializeParam(
              widget.communityRef,
              ParamType.DocumentReference,
            ),
          }.withoutNulls,
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to publish: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
