import 'dart:html' as html;

void downloadFile(String content, String filename) {
  final blob = html.Blob([content], 'application/json');
  final url = html.Url.createObjectUrlFromBlob(blob);
  (html.document.createElement('a') as html.AnchorElement)
    ..href = url
    ..download = filename
    ..click();
  html.Url.revokeObjectUrl(url);
}
