import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_community_widget.dart' show AddCommunityWidget;
import 'package:flutter/material.dart';

class AddCommunityModel extends FlutterFlowModel<AddCommunityWidget> {
  ///  Local state fields for this page.

  bool? showncommunity = false;

  List<CommunitiesRecord> searchresult = [];
  void addToSearchresult(CommunitiesRecord item) => searchresult.add(item);
  void removeFromSearchresult(CommunitiesRecord item) =>
      searchresult.remove(item);
  void removeAtIndexFromSearchresult(int index) => searchresult.removeAt(index);
  void insertAtIndexInSearchresult(int index, CommunitiesRecord item) =>
      searchresult.insert(index, item);
  void updateSearchresultAtIndex(
          int index, Function(CommunitiesRecord) updateFn) =>
      searchresult[index] = updateFn(searchresult[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // Stores action output result for [Firestore Query - Query a collection] action in TextField widget.
  CommunitiesRecord? result;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();
  }
}
