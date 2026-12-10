import 'dart:js_interop';

import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

import '../constants/app_constants.dart';

Future<bool> downloadResumeImpl() async {
  try {
    final byteData = await rootBundle.load(AppConstants.resumePdfAsset);
    final bytes = byteData.buffer.asUint8List();
    final blob = web.Blob(
      [bytes.toJS].toJS,
      web.BlobPropertyBag(type: 'application/pdf'),
    );
    final objectUrl = web.URL.createObjectURL(blob);

    final anchor =
        web.document.createElement('a') as web.HTMLAnchorElement;
    anchor.href = objectUrl;
    anchor.download = AppConstants.resumeDownloadFileName;
    anchor.style.display = 'none';
    web.document.body?.appendChild(anchor);
    anchor.click();
    anchor.remove();
    web.URL.revokeObjectURL(objectUrl);
    return true;
  } catch (_) {
    return false;
  }
}
