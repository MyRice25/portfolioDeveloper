import 'package:url_launcher/url_launcher.dart';

Future<void> launchAppUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    throw 'Unable to open URL: $url';
  }
}
