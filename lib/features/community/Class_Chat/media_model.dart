import '/flutter_flow/flutter_flow_util.dart';
import 'media_widget.dart' show MediaWidget;
import 'package:flutter/material.dart';

class MediaModel extends FlutterFlowModel<MediaWidget> {
  final TextEditingController messageController = TextEditingController();
  final FocusNode messageFocusNode = FocusNode();
  final ScrollController chatScrollController = ScrollController();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    messageController.dispose();
    messageFocusNode.dispose();
    chatScrollController.dispose();
  }
}
