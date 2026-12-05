import 'package:flutter/material.dart';

// Enhancement 4: app name
const String appName = 'Buzzly';

// Lab 3 - Enhancement 1: profile name
const String profileName = 'Mickey Joy C. Dolosa';

// Lab 3 - Enhancement 1: fallback image used when an image value is empty / fails to load
const String defaultAvatar = 'assets/images/default_avatar.jpg';

// Enhancement 5: color palette (UXITANCE 3 - teal)
const Color fbPrimary = Color(0xFF0C969C);
const Color fbSecondary = Color(0xFF0A7075);
const Color fbDarkPrimary = Color(0xFF032F30);
const Color fbLightPrimary = Color(0xFF6BA3BE);
const Color fbTextColorWhite = Color(0xFFEAF6F6);

bool isNetworkPath(String path) =>
    path.startsWith('http://') || path.startsWith('https://');

// Lab 3 - Enhancement 1: returns an ImageProvider for an asset OR a network path.
// Empty / null value -> fallback asset image.
ImageProvider resolveImage(String? path) {
  final p = path?.trim() ?? '';
  if (p.isEmpty) return const AssetImage(defaultAvatar);
  if (isNetworkPath(p)) return NetworkImage(p);
  return AssetImage(p);
}

// Lab 3 - Enhancement 1: Image widget that handles asset OR network,
// with a fallback when the value is empty or the image fails to load.
Widget appImage(
  String? path, {
  BoxFit fit = BoxFit.cover,
  double? width,
  double? height,
  int? cacheWidth,
}) {
  final p = path?.trim() ?? '';
  Widget fallback() =>
      Image.asset(defaultAvatar, width: width, height: height, fit: fit);
  if (p.isEmpty) return fallback();
  if (isNetworkPath(p)) {
    return Image.network(
      p,
      width: width,
      height: height,
      fit: fit,
      cacheWidth: cacheWidth,
      errorBuilder: (context, error, stack) => fallback(),
    );
  }
  return Image.asset(
    p,
    width: width,
    height: height,
    fit: fit,
    cacheWidth: cacheWidth,
    errorBuilder: (context, error, stack) => fallback(),
  );
}

// Circle avatar that handles asset / network / empty.
Widget appAvatar(String? path, double radius) {
  return CircleAvatar(
    radius: radius,
    backgroundColor: Colors.grey.shade300,
    child: ClipOval(
      child: appImage(path, width: radius * 2, height: radius * 2),
    ),
  );
}
