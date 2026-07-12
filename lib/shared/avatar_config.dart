/// Avatar configuration model for the Insyte avatar system.
///
/// Uses DiceBear "adventurer" style for generating avatars.
/// Each config is encoded as a photo_url saved to the user's Firestore doc.
///
/// DiceBear API: https://api.dicebear.com/10.x/adventurer/png?size=200&options...
library;

import 'dart:convert';

/// Base DiceBear URL for PNG avatars
const _diceBearBase = 'https://api.dicebear.com/10.x/adventurer/png';

/// ============================================================
/// Category definitions — each category holds a list of options
/// ============================================================

class AvatarCategory {
  const AvatarCategory({
    required this.id,
    required this.label,
    required this.icon,
    required this.options,
  });

  final String id;
  final String label;
  final int icon; // codepoint for Icons.*
  final List<AvatarOption> options;
}

class AvatarOption {
  const AvatarOption({
    required this.id,
    required this.label,
  });

  final String id;
  final String label;
}

/// ============================================================
/// Core config — users customize these values
/// ============================================================

class AvatarConfig {
  const AvatarConfig({
    this.seed = '',
    this.hairVariant = 'short01',
    this.hairColor = '2c1b18',
    this.eyesVariant = 'variant15',
    this.eyebrowsVariant = 'variant07',
    this.mouthVariant = 'variant11',
    this.skinColor = 'f1d4b4',
    this.glassesVariant = '',
    this.glassesProbability = 0,
    this.earringsVariant = '',
    this.earringsProbability = 0,
    this.detailsVariant = '',
    this.detailsProbability = 0,
    this.backgroundColor = '6366F1',
  });

  final String seed;
  final String hairVariant;
  final String hairColor;
  final String eyesVariant;
  final String eyebrowsVariant;
  final String mouthVariant;
  final String skinColor;
  final String glassesVariant;
  final int glassesProbability;
  final String earringsVariant;
  final int earringsProbability;
  final String detailsVariant;
  final int detailsProbability;
  final String backgroundColor;

  /// Build the DiceBear URL that renders this avatar
  /// Uses exact parameter names from the adventurer style options.json
  String get diceBearUrl {
    final params = <String, String>{
      'size': '256',
      'seed': seed.isNotEmpty ? seed : 'default',
    };

    if (hairVariant.isNotEmpty) params['hairVariant'] = hairVariant;
    if (hairColor.isNotEmpty) params['hairColor'] = hairColor;
    if (eyesVariant.isNotEmpty) params['eyesVariant'] = eyesVariant;
    if (eyebrowsVariant.isNotEmpty) params['eyebrowsVariant'] = eyebrowsVariant;
    if (mouthVariant.isNotEmpty) params['mouthVariant'] = mouthVariant;
    if (skinColor.isNotEmpty) params['skinColor'] = skinColor;
    if (glassesVariant.isNotEmpty) {
      params['glassesVariant'] = glassesVariant;
      if (glassesProbability > 0) {
        params['glassesProbability'] = glassesProbability.toString();
      }
    }
    if (earringsVariant.isNotEmpty) {
      params['earringsVariant'] = earringsVariant;
      if (earringsProbability > 0) {
        params['earringsProbability'] = earringsProbability.toString();
      }
    }
    if (detailsVariant.isNotEmpty) {
      params['detailsVariant'] = detailsVariant;
      if (detailsProbability > 0) {
        params['detailsProbability'] = detailsProbability.toString();
      }
    }
    if (backgroundColor.isNotEmpty) {
      params['backgroundColor'] = backgroundColor;
    }

    final query = params.entries
        .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
    return '$_diceBearBase?$query';
  }

  /// Serialize to JSON for Firestore storage
  Map<String, dynamic> toJson() => {
        'seed': seed,
        'hairVariant': hairVariant,
        'hairColor': hairColor,
        'eyesVariant': eyesVariant,
        'eyebrowsVariant': eyebrowsVariant,
        'mouthVariant': mouthVariant,
        'skinColor': skinColor,
        'glassesVariant': glassesVariant,
        'glassesProbability': glassesProbability,
        'earringsVariant': earringsVariant,
        'earringsProbability': earringsProbability,
        'detailsVariant': detailsVariant,
        'detailsProbability': detailsProbability,
        'backgroundColor': backgroundColor,
      };

  factory AvatarConfig.fromJson(Map<String, dynamic> json) => AvatarConfig(
        seed: json['seed'] as String? ?? '',
        hairVariant: json['hairVariant'] as String? ?? 'short01',
        hairColor: json['hairColor'] as String? ?? '2c1b18',
        eyesVariant: json['eyesVariant'] as String? ?? 'variant15',
        eyebrowsVariant: json['eyebrowsVariant'] as String? ?? 'variant07',
        mouthVariant: json['mouthVariant'] as String? ?? 'variant11',
        skinColor: json['skinColor'] as String? ?? 'f1d4b4',
        glassesVariant: json['glassesVariant'] as String? ?? '',
        glassesProbability: json['glassesProbability'] as int? ?? 0,
        earringsVariant: json['earringsVariant'] as String? ?? '',
        earringsProbability: json['earringsProbability'] as int? ?? 0,
        detailsVariant: json['detailsVariant'] as String? ?? '',
        detailsProbability: json['detailsProbability'] as int? ?? 0,
        backgroundColor: json['backgroundColor'] as String? ?? '6366F1',
      );

  AvatarConfig copyWith({
    String? seed,
    String? hairVariant,
    String? hairColor,
    String? eyesVariant,
    String? eyebrowsVariant,
    String? mouthVariant,
    String? skinColor,
    String? glassesVariant,
    int? glassesProbability,
    String? earringsVariant,
    int? earringsProbability,
    String? detailsVariant,
    int? detailsProbability,
    String? backgroundColor,
  }) =>
      AvatarConfig(
        seed: seed ?? this.seed,
        hairVariant: hairVariant ?? this.hairVariant,
        hairColor: hairColor ?? this.hairColor,
        eyesVariant: eyesVariant ?? this.eyesVariant,
        eyebrowsVariant: eyebrowsVariant ?? this.eyebrowsVariant,
        mouthVariant: mouthVariant ?? this.mouthVariant,
        skinColor: skinColor ?? this.skinColor,
        glassesVariant: glassesVariant ?? this.glassesVariant,
        glassesProbability: glassesProbability ?? this.glassesProbability,
        earringsVariant: earringsVariant ?? this.earringsVariant,
        earringsProbability: earringsProbability ?? this.earringsProbability,
        detailsVariant: detailsVariant ?? this.detailsVariant,
        detailsProbability: detailsProbability ?? this.detailsProbability,
        backgroundColor: backgroundColor ?? this.backgroundColor,
      );

  /// Generate a thumbnail URL with just one option changed
  String thumbnailUrlFor(String category, String optionId) {
    final config = copyWith(
      hairVariant: category == 'hair' ? optionId : hairVariant,
      eyesVariant: category == 'eyes' ? optionId : eyesVariant,
      eyebrowsVariant: category == 'eyebrows' ? optionId : eyebrowsVariant,
      mouthVariant: category == 'mouth' ? optionId : mouthVariant,
      glassesVariant: category == 'glasses' ? optionId : glassesVariant,
      glassesProbability:
          category == 'glasses' ? (optionId.isEmpty ? 0 : 100) : glassesProbability,
      earringsVariant: category == 'earrings' ? optionId : earringsVariant,
      earringsProbability:
          category == 'earrings' ? (optionId.isEmpty ? 0 : 100) : earringsProbability,
      detailsVariant: category == 'details' ? optionId : detailsVariant,
      detailsProbability:
          category == 'details' ? (optionId.isEmpty ? 0 : 100) : detailsProbability,
      skinColor: category == 'skinColor' ? optionId : skinColor,
      hairColor: category == 'hairColor' ? optionId : hairColor,
      backgroundColor:
          category == 'backgroundColor' ? optionId : backgroundColor,
    );
    return config.diceBearUrl;
  }
}

/// ============================================================
/// All available options for each category
/// ============================================================

const List<String> skinColors = [
  'f1d4b4', // Light
  'f3c9a4', // Fair
  'e8b589', // Medium
  'd99b6c', // Tan
  'c07c51', // Olive
  '9e5f3a', // Brown
  '75431f', // Dark
  '4a2810', // Deep
];

const List<String> hairColors = [
  '2c1b18', // Dark Brown
  '1c1c1c', // Black
  '5c3a1e', // Brown
  '8b5e3c', // Chestnut
  'b8864e', // Auburn
  'd4a373', // Light Brown
  'e8c88a', // Blonde
  'f0d78c', // Platinum Blonde
  'c0c0c0', // Silver
  'e06c6c', // Rose Gold
  '6b5b95', // Purple
  '88b04b', // Green
  'f7cac9', // Pastel Pink
  '008080', // Teal
  'ff6b6b', // Red
  'ffd700', // Gold
];

const List<String> bgColors = [
  '6366F1', // Indigo
  '8B5CF6', // Violet
  '3B82F6', // Blue
  '06B6D4', // Cyan
  '22C55E', // Green
  'F59E0B', // Amber
  'EF4444', // Red
  'EC4899', // Pink
  '14B8A6', // Teal
  'F97316', // Orange
  'A855F7', // Purple
  '64748B', // Slate
  '1E293B', // Dark Navy
  'FFFFFF', // White
  '000000', // Black
  'F8FAFC', // Light Gray
];

/// Build the full category list
List<AvatarCategory> buildAvatarCategories(AvatarConfig config) {
  return [
    AvatarCategory(
      id: 'hair',
      label: 'Hair',
      icon: 0xe80c, // Icons.face
      options: [
        const AvatarOption(id: 'short01', label: 'Short 1'),
        const AvatarOption(id: 'short02', label: 'Short 2'),
        const AvatarOption(id: 'short03', label: 'Short 3'),
        const AvatarOption(id: 'short04', label: 'Short 4'),
        const AvatarOption(id: 'short05', label: 'Short 5'),
        const AvatarOption(id: 'short06', label: 'Short 6'),
        const AvatarOption(id: 'short07', label: 'Short 7'),
        const AvatarOption(id: 'short08', label: 'Short 8'),
        const AvatarOption(id: 'short09', label: 'Short 9'),
        const AvatarOption(id: 'short10', label: 'Short 10'),
        const AvatarOption(id: 'short11', label: 'Short 11'),
        const AvatarOption(id: 'short12', label: 'Short 12'),
        const AvatarOption(id: 'short13', label: 'Short 13'),
        const AvatarOption(id: 'short14', label: 'Short 14'),
        const AvatarOption(id: 'short15', label: 'Short 15'),
        const AvatarOption(id: 'short16', label: 'Short 16'),
        const AvatarOption(id: 'short17', label: 'Short 17'),
        const AvatarOption(id: 'short18', label: 'Short 18'),
        const AvatarOption(id: 'short19', label: 'Short 19'),
        const AvatarOption(id: 'long01', label: 'Long 1'),
        const AvatarOption(id: 'long02', label: 'Long 2'),
        const AvatarOption(id: 'long03', label: 'Long 3'),
        const AvatarOption(id: 'long04', label: 'Long 4'),
        const AvatarOption(id: 'long05', label: 'Long 5'),
        const AvatarOption(id: 'long06', label: 'Long 6'),
        const AvatarOption(id: 'long07', label: 'Long 7'),
        const AvatarOption(id: 'long08', label: 'Long 8'),
        const AvatarOption(id: 'long09', label: 'Long 9'),
        const AvatarOption(id: 'long10', label: 'Long 10'),
        const AvatarOption(id: 'long11', label: 'Long 11'),
        const AvatarOption(id: 'long12', label: 'Long 12'),
        const AvatarOption(id: 'long13', label: 'Long 13'),
        const AvatarOption(id: 'long14', label: 'Long 14'),
        const AvatarOption(id: 'long15', label: 'Long 15'),
        const AvatarOption(id: 'long16', label: 'Long 16'),
        const AvatarOption(id: 'long17', label: 'Long 17'),
        const AvatarOption(id: 'long18', label: 'Long 18'),
        const AvatarOption(id: 'long19', label: 'Long 19'),
        const AvatarOption(id: 'long20', label: 'Long 20'),
        const AvatarOption(id: 'long21', label: 'Long 21'),
        const AvatarOption(id: 'long22', label: 'Long 22'),
        const AvatarOption(id: 'long23', label: 'Long 23'),
        const AvatarOption(id: 'long24', label: 'Long 24'),
        const AvatarOption(id: 'long25', label: 'Long 25'),
        const AvatarOption(id: 'long26', label: 'Long 26'),
      ],
    ),
    AvatarCategory(
      id: 'hairColor',
      label: 'Hair Color',
      icon: 0xe153, // Icons.palette
      options: hairColors
          .map((c) => AvatarOption(id: c, label: _colorLabel(c)))
          .toList(),
    ),
    AvatarCategory(
      id: 'eyes',
      label: 'Eyes',
      icon: 0xe8f4, // Icons.visibility
      options: List.generate(
        26,
        (i) => AvatarOption(
          id: 'variant${_pad(i + 1)}',
          label: 'Style ${i + 1}',
        ),
      ),
    ),
    AvatarCategory(
      id: 'eyebrows',
      label: 'Brows',
      icon: 0xe409, // Icons.filter_frames
      options: List.generate(
        15,
        (i) => AvatarOption(
          id: 'variant${_pad(i + 1)}',
          label: 'Style ${i + 1}',
        ),
      ),
    ),
    AvatarCategory(
      id: 'mouth',
      label: 'Mouth',
      icon: 0xe8d0, // Icons.emoji_emotions
      options: List.generate(
        30,
        (i) => AvatarOption(
          id: 'variant${_pad(i + 1)}',
          label: 'Style ${i + 1}',
        ),
      ),
    ),
    AvatarCategory(
      id: 'glasses',
      label: 'Glasses',
      icon: 0xe8b0, // Icons.glasses
      options: const [
        AvatarOption(id: '', label: 'None'),
        AvatarOption(id: 'variant01', label: 'Classic'),
        AvatarOption(id: 'variant02', label: 'Round'),
        AvatarOption(id: 'variant03', label: 'Sunglasses'),
        AvatarOption(id: 'variant04', label: 'Aviator'),
        AvatarOption(id: 'variant05', label: 'Geek'),
      ],
    ),
    AvatarCategory(
      id: 'earrings',
      label: 'Earrings',
      icon: 0xe2d3, // Icons.earbuds
      options: const [
        AvatarOption(id: '', label: 'None'),
        AvatarOption(id: 'variant01', label: 'Stud'),
        AvatarOption(id: 'variant02', label: 'Hoop'),
        AvatarOption(id: 'variant03', label: 'Dangle'),
        AvatarOption(id: 'variant04', label: 'Cluster'),
        AvatarOption(id: 'variant05', label: 'Cuff'),
        AvatarOption(id: 'variant06', label: 'Drop'),
      ],
    ),
    AvatarCategory(
      id: 'details',
      label: 'Details',
      icon: 0xe87c, // Icons.auto_awesome
      options: const [
        AvatarOption(id: '', label: 'None'),
        AvatarOption(id: 'birthmark', label: 'Birthmark'),
        AvatarOption(id: 'blush', label: 'Blush'),
        AvatarOption(id: 'freckles', label: 'Freckles'),
        AvatarOption(id: 'mustache', label: 'Mustache'),
      ],
    ),
    AvatarCategory(
      id: 'skinColor',
      label: 'Skin',
      icon: 0xe30a, // Icons.touch_app
      options: skinColors
          .map((c) => AvatarOption(id: c, label: _colorLabel(c)))
          .toList(),
    ),
    AvatarCategory(
      id: 'backgroundColor',
      label: 'Background',
      icon: 0xe491, // Icons.color_lens
      options: bgColors
          .map((c) => AvatarOption(id: c, label: _colorLabel(c)))
          .toList(),
    ),
  ];
}

String _pad(int n) => n.toString().padLeft(2, '0');

String _colorLabel(String hex) {
  // Return a human-friendly label for common colors
  const labels = {
    '2c1b18': 'Dark Brown',
    '1c1c1c': 'Black',
    '5c3a1e': 'Brown',
    '8b5e3c': 'Chestnut',
    'b8864e': 'Auburn',
    'd4a373': 'Light Brown',
    'e8c88a': 'Blonde',
    'f0d78c': 'Platinum',
    'c0c0c0': 'Silver',
    'e06c6c': 'Rose Gold',
    '6b5b95': 'Purple',
    '88b04b': 'Green',
    'f7cac9': 'Pastel Pink',
    '008080': 'Teal',
    'ff6b6b': 'Red',
    'ffd700': 'Gold',
    'f1d4b4': 'Light',
    'f3c9a4': 'Fair',
    'e8b589': 'Medium',
    'd99b6c': 'Tan',
    'c07c51': 'Olive',
    '9e5f3a': 'Brown',
    '75431f': 'Dark',
    '4a2810': 'Deep',
    '6366F1': 'Indigo',
    '8B5CF6': 'Violet',
    '3B82F6': 'Blue',
    '06B6D4': 'Cyan',
    '22C55E': 'Green',
    'F59E0B': 'Amber',
    'EF4444': 'Red',
    'EC4899': 'Pink',
    '14B8A6': 'Teal',
    'F97316': 'Orange',
    'A855F7': 'Purple',
    '64748B': 'Slate',
    '1E293B': 'Dark Navy',
    'FFFFFF': 'White',
    '000000': 'Black',
    'F8FAFC': 'Light Gray',
  };
  return labels[hex.toLowerCase()] ?? '#$hex';
}

/// Parse a saved photo_url into an AvatarConfig.
/// If it's an old-style URL (not a DiceBear URL), return default.
AvatarConfig parseAvatarConfig(String? photoUrl) {
  if (photoUrl == null || photoUrl.isEmpty) return const AvatarConfig();
  // Check if it's a DiceBear URL encoded with #config=JSON
  if (photoUrl.startsWith('db#')) {
    try {
      final jsonStr = utf8.decode(base64Url.decode(photoUrl.substring(3)));
      final map = jsonDecode(jsonStr) as Map<String, dynamic>;
      return AvatarConfig.fromJson(map);
    } catch (_) {
      return const AvatarConfig();
    }
  }
  // Legacy URL - return defaults
  return const AvatarConfig();
}

/// Encode an AvatarConfig into a compact string for photo_url storage.
String encodeAvatarConfig(AvatarConfig config) {
  final jsonStr = jsonEncode(config.toJson());
  final b64 = base64Url.encode(utf8.encode(jsonStr));
  return 'db#$b64';
}
