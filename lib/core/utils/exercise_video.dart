import 'package:url_launcher/url_launcher.dart';

/// Builds a YouTube search URL from an exercise name key.
String exerciseVideoSearchUrl(String nameKey) {
  final searchTerm =
      '${nameKey.replaceAll('ex_', '').replaceAll('_', ' ')} exercise tutorial';
  return 'https://www.youtube.com/results?search_query=${Uri.encodeQueryComponent(searchTerm)}';
}

/// Opens the YouTube search results for the given exercise in an
/// external browser.
Future<void> launchExerciseVideo(String nameKey) async {
  final url = Uri.parse(exerciseVideoSearchUrl(nameKey));
  await launchUrl(url, mode: LaunchMode.externalApplication);
}
