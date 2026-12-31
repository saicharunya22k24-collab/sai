import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Immutable snapshot of the local user profile shown on the Welcome screen.
class UserProfile {
  const UserProfile({
    this.name = defaultName,
    this.avatarIndex = 0,
  });

  static const String defaultName = 'Alex';
  static const int avatarCount = 6;

  final String name;
  final int avatarIndex;

  String get displayName {
    final trimmed = name.trim();
    return trimmed.isEmpty ? defaultName : trimmed;
  }

  String get initials {
    final parts = displayName
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'A';
    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }
    return (parts.first.characters.take(1).toString() +
            parts.last.characters.take(1).toString())
        .toUpperCase();
  }

  UserProfile copyWith({String? name, int? avatarIndex}) {
    return UserProfile(
      name: name ?? this.name,
      avatarIndex: (avatarIndex ?? this.avatarIndex).clamp(0, avatarCount - 1),
    );
  }
}

/// Manages and persists the user's name and selected profile picture preset.
class UserProfileController extends ChangeNotifier {
  UserProfileController({UserProfile initialProfile = const UserProfile()})
      : _profile = UserProfile(
          name: initialProfile.name,
          avatarIndex: initialProfile.avatarIndex.clamp(0, UserProfile.avatarCount - 1),
        );

  static const String keyName = 'user_profile_name';
  static const String keyAvatarIndex = 'user_profile_avatar_index';

  UserProfile _profile;

  UserProfile get profile => _profile;

  /// Loads the persisted profile from [SharedPreferences].
  static Future<UserProfile> loadFromPrefs([SharedPreferences? instance]) async {
    try {
      final prefs = instance ?? await SharedPreferences.getInstance();
      final name = prefs.getString(keyName) ?? UserProfile.defaultName;
      final index = prefs.getInt(keyAvatarIndex) ?? 0;
      return UserProfile(
        name: name,
        avatarIndex: index.clamp(0, UserProfile.avatarCount - 1),
      );
    } catch (_) {
      return const UserProfile();
    }
  }

  /// Updates the user's name and/or avatar preset and saves it locally.
  Future<void> updateProfile({required String name, required int avatarIndex}) async {
    final cleanedName = name.trim().isEmpty ? UserProfile.defaultName : name.trim();
    final clampedIndex = avatarIndex.clamp(0, UserProfile.avatarCount - 1);

    _profile = UserProfile(name: cleanedName, avatarIndex: clampedIndex);
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(keyName, cleanedName);
      await prefs.setInt(keyAvatarIndex, clampedIndex);
    } catch (_) {
      // Non-fatal if local storage is unavailable.
    }
  }
}

/// Exposes [UserProfileController] to descendant widgets.
class UserProfileScope extends InheritedNotifier<UserProfileController> {
  const UserProfileScope({
    super.key,
    required UserProfileController controller,
    required super.child,
  }) : super(notifier: controller);

  static UserProfileController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<UserProfileScope>();
    assert(scope != null, 'No UserProfileScope found in widget tree.');
    return scope!.notifier!;
  }

  static UserProfileController? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<UserProfileScope>()?.notifier;
  }
}
