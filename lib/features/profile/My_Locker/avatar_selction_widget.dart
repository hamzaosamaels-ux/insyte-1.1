import 'dart:ui';

import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/shared/avatar_config.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'avatar_selction_model.dart';
export 'avatar_selction_model.dart';

class AvatarSelctionWidget extends StatefulWidget {
  const AvatarSelctionWidget({
    super.key,
    this.isTab = false,
  });

  final bool isTab;

  static String routeName = 'avatar_selction';
  static String routePath = '/avatarSelction';

  @override
  State<AvatarSelctionWidget> createState() => _AvatarSelctionWidgetState();
}

class _AvatarSelctionWidgetState extends State<AvatarSelctionWidget> {
  late AvatarSelctionModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  late AvatarConfig _config;
  late List<AvatarCategory> _categories;
  int _selectedCategory = 0;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AvatarSelctionModel());

    // Try loading config from the dedicated avatar_config field first
    final storedConfig = _loadStoredConfig();
    if (storedConfig != null) {
      _config = storedConfig;
    } else {
      // Fall back to parsing the legacy photo_url
      _config = parseAvatarConfig(currentUserPhoto);
    }
    _categories = buildAvatarCategories(_config);
    // Seed from user ID so default avatar is deterministic
    if (_config.seed.isEmpty) {
      _config = _config.copyWith(seed: currentUserUid.isNotEmpty ? currentUserUid : 'user');
    }
  }

  AvatarConfig? _loadStoredConfig() {
    try {
      final doc = currentUserDocument;
      if (doc == null) return null;
      // Access the raw snapshot data since avatar_config isn't in the schema
      final rawData = doc.snapshotData;
      final configStr = rawData['avatar_config'] as String?;
      if (configStr != null && configStr.startsWith('db#')) {
        return parseAvatarConfig(configStr);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final content = Column(
      children: [
        // --- Avatar preview ---
        _buildPreview(context, theme),
        // --- Category selector ---
        _buildCategoryBar(context, theme),
        // --- Options grid ---
        Expanded(child: _buildOptionsGrid(context, theme)),
        // --- Save button ---
        _buildBottomBar(context, theme),
      ],
    );

    if (widget.isTab) return content;

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primaryBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: theme.primaryText, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Customize Avatar',
          style: GoogleFonts.outfit(
            color: theme.primaryText,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: content,
    );
  }

  // ================================================================
  // Avatar preview card
  // ================================================================
  Widget _buildPreview(BuildContext context, FlutterFlowTheme theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(int.parse('FF${_config.backgroundColor}', radix: 16)).withValues(alpha: 0.15),
            theme.primaryBackground,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Color(int.parse('FF${_config.backgroundColor}', radix: 16)).withValues(alpha: 0.2),
                  theme.secondaryBackground,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(int.parse('FF${_config.backgroundColor}', radix: 16)).withValues(alpha: 0.25),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.network(
                _config.diceBearUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: progress.expectedTotalBytes != null
                          ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                          : null,
                      color: theme.primary,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Icon(Icons.person, size: 64, color: theme.secondaryText),
                ),
              ),
            ),
          ).animate().shimmer(duration: 800.ms, color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 16),
          Text(
            'Tap a category below to customize',
            style: theme.typography.labelSmall.copyWith(
              color: theme.secondaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // Horizontal category bar (Snapchat-style)
  // ================================================================
  Widget _buildCategoryBar(BuildContext context, FlutterFlowTheme theme) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        border: Border(
          bottom: BorderSide(color: theme.alternate.withValues(alpha: 0.3)),
        ),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected = index == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? theme.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? theme.primary : theme.alternate.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    IconData(cat.icon, fontFamily: 'MaterialIcons'),
                    size: 18,
                    color: isSelected ? Colors.white : theme.primaryText,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    cat.label,
                    style: theme.typography.labelSmall.copyWith(
                      color: isSelected ? Colors.white : theme.primaryText,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ================================================================
  // Options grid
  // ================================================================
  Widget _buildOptionsGrid(BuildContext context, FlutterFlowTheme theme) {
    final cat = _categories[_selectedCategory];
    final isColorCat = cat.id == 'hairColor' || cat.id == 'skinColor' || cat.id == 'backgroundColor';

    return Container(
      color: theme.primaryBackground,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isColorCat ? 4 : 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: isColorCat ? 0.9 : 0.85,
        ),
        itemCount: cat.options.length,
        itemBuilder: (context, index) {
          final opt = cat.options[index];
          final isSelected = _isOptionSelected(cat.id, opt.id);
          return _buildOptionCard(context, theme, cat, opt, isSelected);
        },
      ),
    );
  }

  bool _isOptionSelected(String catId, String optId) {
    switch (catId) {
      case 'hair':
        return _config.hairVariant == optId;
      case 'hairColor':
        return _config.hairColor == optId;
      case 'eyes':
        return _config.eyesVariant == optId;
      case 'eyebrows':
        return _config.eyebrowsVariant == optId;
      case 'mouth':
        return _config.mouthVariant == optId;
      case 'glasses':
        return _config.glassesVariant == optId;
      case 'earrings':
        return _config.earringsVariant == optId;
      case 'details':
        return _config.detailsVariant == optId;
      case 'skinColor':
        return _config.skinColor == optId;
      case 'backgroundColor':
        return _config.backgroundColor == optId;
      default:
        return false;
    }
  }

  Widget _buildOptionCard(
    BuildContext context,
    FlutterFlowTheme theme,
    AvatarCategory cat,
    AvatarOption opt,
    bool isSelected,
  ) {
    final isColorOpt = cat.id == 'hairColor' || cat.id == 'skinColor' || cat.id == 'backgroundColor';

    if (isColorOpt && opt.id.isNotEmpty) {
      // Color swatch
      return GestureDetector(
        onTap: () => _selectOption(cat.id, opt.id),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Color(int.parse('FF${opt.id}', radix: 16)),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? Colors.white : Colors.transparent,
              width: 3,
            ),
            boxShadow: isSelected
                ? [BoxShadow(color: Colors.white.withValues(alpha: 0.3), blurRadius: 12)]
                : [],
          ),
          child: isSelected
              ? const Center(child: Icon(Icons.check, color: Colors.white, size: 28))
              : null,
        ),
      );
    }

    // Regular option card with thumbnail
    final thumbUrl = _config.thumbnailUrlFor(cat.id, opt.id);
    final hasThumb = opt.id.isNotEmpty;

    return GestureDetector(
      onTap: () => _selectOption(cat.id, opt.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? theme.primary.withValues(alpha: 0.1) : theme.secondaryBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? theme.primary : theme.alternate.withValues(alpha: 0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (hasThumb)
              Padding(
                padding: const EdgeInsets.all(6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    height: 64,
                    width: 64,
                    child: Image.network(
                      thumbUrl,
                      fit: BoxFit.contain,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.person_outline,
                        size: 28,
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                opt.label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.typography.labelSmall.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 10,
                  color: isSelected ? theme.primary : theme.primaryText,
                ),
              ),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  void _selectOption(String catId, String optId) {
    setState(() {
      switch (catId) {
        case 'hair':
          _config = _config.copyWith(hairVariant: optId);
          break;
        case 'hairColor':
          _config = _config.copyWith(hairColor: optId);
          break;
        case 'eyes':
          _config = _config.copyWith(eyesVariant: optId);
          break;
        case 'eyebrows':
          _config = _config.copyWith(eyebrowsVariant: optId);
          break;
        case 'mouth':
          _config = _config.copyWith(mouthVariant: optId);
          break;
        case 'glasses':
          _config = _config.copyWith(
            glassesVariant: optId,
            glassesProbability: optId.isEmpty ? 0 : 100,
          );
          break;
        case 'earrings':
          _config = _config.copyWith(
            earringsVariant: optId,
            earringsProbability: optId.isEmpty ? 0 : 100,
          );
          break;
        case 'details':
          _config = _config.copyWith(
            detailsVariant: optId,
            detailsProbability: optId.isEmpty ? 0 : 100,
          );
          break;
        case 'skinColor':
          _config = _config.copyWith(skinColor: optId);
          break;
        case 'backgroundColor':
          _config = _config.copyWith(backgroundColor: optId);
          break;
      }
    });
  }

  // ================================================================
  // Bottom save bar
  // ================================================================
  Widget _buildBottomBar(BuildContext context, FlutterFlowTheme theme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Randomize button
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: theme.alternate,
                borderRadius: BorderRadius.circular(16),
              ),
              child: IconButton(
                icon: Icon(Icons.shuffle_rounded, color: theme.primaryText),
                onPressed: _randomize,
                tooltip: 'Randomize',
              ),
            ),
            const SizedBox(width: 12),
            // Save button
            Expanded(
              child: FFButtonWidget(
                onPressed: _saving ? null : _save,
                text: _saving ? 'Saving...' : 'Save Avatar',
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 56,
                  color: theme.primary,
                  textStyle: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  elevation: 0,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      // Save both the config (for editing later) and the display URL
      final encodedConfig = encodeAvatarConfig(_config);
      await currentUserReference!.update({
        'photo_url': _config.diceBearUrl, // Direct DiceBear URL for display
        'avatar_config': encodedConfig,   // Config JSON for editing later
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Avatar saved!'),
              ],
            ),
            backgroundColor: FlutterFlowTheme.of(context).primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        if (!widget.isTab) context.pop();
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _randomize() {
    final rng = DateTime.now().microsecondsSinceEpoch;
    setState(() {
      _config = AvatarConfig(
        seed: _config.seed,
        hairVariant: _categories[0].options[rng % _categories[0].options.length].id,
        hairColor: hairColors[rng % hairColors.length],
        eyesVariant: _categories[2].options[rng % _categories[2].options.length].id,
        eyebrowsVariant: _categories[3].options[rng % _categories[3].options.length].id,
        mouthVariant: _categories[4].options[rng % _categories[4].options.length].id,
        skinColor: skinColors[rng % skinColors.length],
        glassesVariant: rng % 3 == 0 ? _categories[5].options[1 + rng % 5].id : '',
        glassesProbability: rng % 3 == 0 ? 100 : 0,
        earringsVariant: rng % 3 == 0 ? _categories[6].options[1 + rng % 6].id : '',
        earringsProbability: rng % 3 == 0 ? 100 : 0,
        detailsVariant: rng % 4 == 0 ? _categories[7].options[1 + rng % 4].id : '',
        detailsProbability: rng % 4 == 0 ? 100 : 0,
        backgroundColor: bgColors[rng % bgColors.length],
      );
    });
  }
}
