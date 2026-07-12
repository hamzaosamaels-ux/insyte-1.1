import 'package:cloud_firestore/cloud_firestore.dart';

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/users_record.dart';

/// Centralised service for tracking which tasks a student has completed
/// within a community.
///
/// Persistence is handled via the `CompletedTasks` array on the student's
/// [ProgressRecord] under the community subcollection.
class TaskCompletionService {
  TaskCompletionService._();

  // ------------------------------------------------------------------
  // Helpers
  // ------------------------------------------------------------------

  /// The current user's own [DocumentReference], or `null`.
  static DocumentReference? get _currentRef {
    final uid = currentUserUid;
    if (uid == null) return null;
    return UsersRecord.collection.doc(uid);
  }

  /// Returns a Stream of the current student's [ProgressRecord] for
  /// the given community, creating one on-the-fly if it doesn't exist.
  ///
  /// The stream emits `ProgressRecord` instances reactively, so the UI
  /// stays in sync with Firestore writes.
  static Stream<ProgressRecord?> progressStream(
    DocumentReference communityRef,
  ) {
    final studentRef = _currentRef;
    if (studentRef == null) {
      return Stream.value(null);
    }

    // Listen to the filtered query
    return queryProgressRecord(
      parent: communityRef,
      queryBuilder: (q) =>
          q.where('Student', isEqualTo: studentRef).limit(1),
      singleRecord: true,
    ).map((records) => records.isNotEmpty ? records.first : null);
  }

  /// Toggles the completion status of [taskRef] for the current student
  /// inside [communityRef].
  ///
  /// Returns `true` if the task is now **completed**, or `false` if it was
  /// uncompleted.
  static Future<bool> toggle(
    DocumentReference communityRef,
    DocumentReference taskRef,
  ) async {
    final studentRef = _currentRef;
    if (studentRef == null) return false;

    // Look up existing progress record
    final existing = await queryProgressRecordOnce(
      parent: communityRef,
      queryBuilder: (q) =>
          q.where('Student', isEqualTo: studentRef).limit(1),
      singleRecord: true,
    );

    final isCurrentlyCompleted = existing.isNotEmpty &&
        existing.first.completedTasks.contains(taskRef);

    if (existing.isNotEmpty) {
      // Update existing record
      if (isCurrentlyCompleted) {
        await existing.first.reference.update({
          'CompletedTasks': FieldValue.arrayRemove([taskRef]),
        });
      } else {
        await existing.first.reference.update({
          'CompletedTasks': FieldValue.arrayUnion([taskRef]),
        });
      }
    } else {
      // Create a new progress record with this task already completed
      final docRef = ProgressRecord.createDoc(communityRef);
      await docRef.set(createProgressRecordData(
        student: studentRef,
        community: communityRef,
        starsNum: 0,
        completedTasks: [taskRef],
      ));
    }

    return isCurrentlyCompleted ? false : true;
  }

  /// Returns `true` if the current student has completed [taskRef] in
  /// [communityRef].
  ///
  /// This is a one-shot read; prefer [progressStream] for reactive UIs.
  static Future<bool> isCompleted(
    DocumentReference communityRef,
    DocumentReference taskRef,
  ) async {
    final studentRef = _currentRef;
    if (studentRef == null) return false;

    final existing = await queryProgressRecordOnce(
      parent: communityRef,
      queryBuilder: (q) =>
          q.where('Student', isEqualTo: studentRef).limit(1),
      singleRecord: true,
    );

    return existing.isNotEmpty &&
        existing.first.completedTasks.contains(taskRef);
  }

  /// Returns the ratio (0.0 – 1.0) of tasks the current student has
  /// completed in [communityRef].
  ///
  /// This is a one-shot read; prefer [progressStream] for reactive UIs.
  static Future<double> completionRatio(
    DocumentReference communityRef,
  ) async {
    final studentRef = _currentRef;
    if (studentRef == null) return 0.0;

    final existing = await queryProgressRecordOnce(
      parent: communityRef,
      queryBuilder: (q) =>
          q.where('Student', isEqualTo: studentRef).limit(1),
      singleRecord: true,
    );

    if (existing.isEmpty) return 0.0;

    final total = await queryTaskRecordCount(parent: communityRef);
    if (total == 0) return 0.0;

    return existing.first.completedTasks.length / total;
  }
}
