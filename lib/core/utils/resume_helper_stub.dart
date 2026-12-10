import 'package:flutter/services.dart';

import '../constants/app_constants.dart';

Future<bool> downloadResumeImpl() async {
  try {
    await rootBundle.load(AppConstants.resumePdfAsset);
    return true;
  } catch (_) {
    return false;
  }
}
