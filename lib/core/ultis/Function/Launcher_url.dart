import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

Future<void> launchCustomUrl(context, String urlString) async {
  Uri url = Uri.parse(urlString);
  if (await url_launcher.canLaunchUrl(url)) {
    await url_launcher.launchUrl(url);
  } else {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Can\'t launch $urlString')));
  }
}
