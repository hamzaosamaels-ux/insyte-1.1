import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'communities_widget.dart' show CommunitiesWidget;
import 'package:flutter/material.dart';

class CommunitiesModel extends FlutterFlowModel<CommunitiesWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> communities = [];
  void addToCommunities(DocumentReference item) => communities.add(item);
  void removeFromCommunities(DocumentReference item) =>
      communities.remove(item);
  void removeAtIndexFromCommunities(int index) => communities.removeAt(index);
  void insertAtIndexInCommunities(int index, DocumentReference item) =>
      communities.insert(index, item);
  void updateCommunitiesAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      communities[index] = updateFn(communities[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Communities widget.
  List<UsersRecord>? users;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
