// lib/utils/url_validator.dart
bool isValidUrl(String? input) {
  if (input == null) return false;
  final Uri? uri = Uri.tryParse(input);
  return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
}