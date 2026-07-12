import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/schema/users_record.dart';
import '/backend/schema/communities_record.dart';

/// App-wide roles.
enum AppRole {
  /// Regular student / member.
  student,

  /// Teacher / cooperator who can manage community content.
  teacher,

  /// Unauthenticated visitor.
  guest,
}

/// Result of a permission check, including a human-readable reason.
@immutable
class PermissionResult {
  const PermissionResult({
    required this.allowed,
    this.reason,
  });

  final bool allowed;
  final String? reason;

  static const PermissionResult ok = PermissionResult(allowed: true);
  static const PermissionResult deny(String reason) =>
      PermissionResult(allowed: false, reason: reason);
}

/// Client-side auth guard that centralises permission logic.
///
/// **Note:** These checks are a convenience layer for the UI (hiding buttons,
/// showing errors).  The real security boundary is **Firestore security rules**.
/// Never rely on client-side checks alone.
class AuthGuard {
  AuthGuard._();

  // ------------------------------------------------------------------
  // Role helpers
  // ------------------------------------------------------------------

  /// The current Firebase Auth user's UID, or `null`.
  static String? get currentUid => currentUserUid;

  /// Returns the role of the currently logged-in user.
  ///
  /// Returns [AppRole.guest] when not authenticated.
  static AppRole currentRole({
    UsersRecord? userRecord,
  }) {
    if (!isLoggedIn) return AppRole.guest;
    if (userRecord != null) return userRecord.teacher ? AppRole.teacher : AppRole.student;
    // Fallback – the caller should pass the document when available.
    return AppRole.student;
  }

  // ------------------------------------------------------------------
  // Community-level checks
  // ------------------------------------------------------------------

  /// Whether the current user is a member (student or teacher) of [community].
  static Future<bool> isMember(CommunitiesRecord community) async {
    final ref = currentUserRef;
    if (ref == null) return false;
    return community.members.contains(ref) || community.cooperators.contains(ref);
  }

  /// Whether the current user is a cooperator (teacher) of [community].
  static Future<bool> isCooperator(CommunitiesRecord community) async {
    final ref = currentUserRef;
    if (ref == null) return false;
    return community.cooperators.contains(ref);
  }

  /// Whether the current user can **write** to content in [community].
  static Future<bool> canWriteContent(CommunitiesRecord community) async =>
      isCooperator(community);

  // ------------------------------------------------------------------
  // Action-level permission checks
  // ------------------------------------------------------------------

  /// Checks whether the user can create a community.
  static PermissionResult canCreateCommunity({UsersRecord? userRecord}) {
    if (!isLoggedIn) {
      return PermissionResult.deny('You must be logged in.');
    }
    final role = currentRole(userRecord: userRecord);
    if (role != AppRole.teacher) {
      return PermissionResult.deny('Only teachers can create communities.');
    }
    return PermissionResult.ok;
  }

  /// Checks whether the user can create content (task, lesson, announcement)
  /// inside [community].
  static Future<PermissionResult> canCreateContent(
    CommunitiesRecord community,
  ) async {
    if (!isLoggedIn) {
      return PermissionResult.deny('You must be logged in.');
    }
    if (!await isCooperator(community)) {
      return PermissionResult.deny(
        'Only teachers can create content in this community.',
      );
    }
    return PermissionResult.ok;
  }

  /// Checks whether the user can write to the given message.
  static PermissionResult canWriteMessage({
    required String messageSenderUid,
  }) {
    if (!isLoggedIn) {
      return PermissionResult.deny('You must be logged in.');
    }
    if (messageSenderUid != currentUid) {
      return PermissionResult.deny('You can only edit your own messages.');
    }
    return PermissionResult.ok;
  }

  /// Checks whether the user can view a student's progress in a community.
  static Future<PermissionResult> canViewProgress(
    CommunitiesRecord community, {
    DocumentReference? studentRef,
  }) async {
    if (!isLoggedIn) {
      return PermissionResult.deny('You must be logged in.');
    }
    // Teachers can see all progress.
    if (await isCooperator(community)) return PermissionResult.ok;
    // Students can only see their own progress.
    if (studentRef != null && studentRef == currentUserRef) {
      return PermissionResult.ok;
    }
    return PermissionResult.deny('You cannot view this progress record.');
  }

  // ------------------------------------------------------------------
  // Convenience
  // ------------------------------------------------------------------

  /// The current user's [DocumentReference] or `null`.
  static DocumentReference? get currentUserRef {
    final uid = currentUid;
    if (uid == null) return null;
    return UsersRecord.collection.doc(uid);
  }
}
