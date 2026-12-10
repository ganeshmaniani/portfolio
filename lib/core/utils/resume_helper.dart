import 'resume_helper_stub.dart'
    if (dart.library.js_interop) 'resume_helper_web.dart' as impl;

/// Downloads or opens the bundled resume PDF across Web and non-Web platforms.
abstract final class ResumeHelper {
  static Future<bool> downloadResume() => impl.downloadResumeImpl();
}
