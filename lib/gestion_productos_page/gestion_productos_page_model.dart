import '/flutter_flow/flutter_flow_util.dart';
import 'gestion_productos_page_widget.dart' show GestionProductosPageWidget;
import 'package:flutter/material.dart';

class GestionProductosPageModel
    extends FlutterFlowModel<GestionProductosPageWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataYey = false;
  FFUploadedFile uploadedLocalFile_uploadDataYey =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataYey = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
