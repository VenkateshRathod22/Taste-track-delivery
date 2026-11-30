import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/l10n.dart';
import '../theme/rider_colors.dart';
import '../widgets/rider_ui.dart';
import 'app_nav.dart';

/// Turn-by-turn apps a rider can open directions in.
enum NavApp { googleMaps, waze, appleMaps }

/// Where to go: coordinates when known, else an address line.
class NavTarget {
  const NavTarget({this.lat, this.lng, this.address});

  final double? lat;
  final double? lng;
  final String? address;

  bool get hasCoordinates => lat != null && lng != null;
  bool get isEmpty => !hasCoordinates && (address == null || address!.isEmpty);
}

/// Directions in the rider's navigation app of choice (Google Maps, Waze,
/// Apple Maps). Asks with a sheet the first time, or every time unless the
/// rider ticks "Remember my choice"; the profile can reset it.
abstract final class NavApps {
  static const _prefKey = 'rider.nav_app';

  /// Apps offered on this platform, in display order.
  static List<NavApp> get offered => [
        NavApp.googleMaps,
        NavApp.waze,
        if (Platform.isIOS) NavApp.appleMaps,
      ];

  static Future<NavApp?> remembered() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final name = prefs.getString(_prefKey);
      return NavApp.values.firstWhereOrNull((a) => a.name == name);
    } catch (_) {
      return null;
    }
  }

  static Future<void> remember(NavApp? app) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (app == null) {
        await prefs.remove(_prefKey);
      } else {
        await prefs.setString(_prefKey, app.name);
      }
    } catch (_) {}
  }

  static String label(NavApp app) => switch (app) {
        NavApp.googleMaps => l10n.navGoogleMaps,
        NavApp.waze => l10n.navWaze,
        NavApp.appleMaps => l10n.navAppleMaps,
      };

  /// The app-specific link, and a web fallback that works without the app.
  static (Uri app, Uri? web) uris(NavApp app, NavTarget target) {
    final ll = target.hasCoordinates ? '${target.lat},${target.lng}' : null;
    final q = Uri.encodeComponent(ll ?? target.address ?? '');
    return switch (app) {
      NavApp.googleMaps => (
          Platform.isIOS
              ? Uri.parse('comgooglemaps://?daddr=$q&directionsmode=driving')
              : Uri.parse('google.navigation:q=$q&mode=d'),
          Uri.parse(
              'https://www.google.com/maps/dir/?api=1&destination=$q&travelmode=driving'),
        ),
      NavApp.waze => (
          ll != null
              ? Uri.parse('waze://?ll=$ll&navigate=yes')
              : Uri.parse('waze://?q=$q&navigate=yes'),
          ll != null
              ? Uri.parse('https://waze.com/ul?ll=$ll&navigate=yes')
              : Uri.parse('https://waze.com/ul?q=$q&navigate=yes'),
        ),
      NavApp.appleMaps => (
          Uri.parse('https://maps.apple.com/?daddr=$q&dirflg=d'),
          null,
        ),
    };
  }

  /// Opens directions to [target]; false when nothing could be opened.
  static Future<bool> open(NavTarget target) async {
    if (target.isEmpty) return false;
    final app = await remembered() ?? await _choose();
    if (app == null) return true; // The rider dismissed the sheet.
    return launchIn(app, target);
  }

  static Future<bool> launchIn(NavApp app, NavTarget target) async {
    final (appUri, web) = uris(app, target);
    for (final uri in [appUri, if (web != null) web]) {
      try {
        if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          return true;
        }
      } catch (_) {
        // Not installed (or no handler): try the web link.
      }
    }
    return false;
  }

  static Future<NavApp?> _choose() =>
      Get.bottomSheet<NavApp>(const _NavAppSheet(),
          backgroundColor: Colors.transparent, isScrollControlled: true);

  /// The profile's "Navigation app" row: pick one to remember, or null to
  /// ask every time.
  static Future<void> pickDefault() async {
    final picked = await Get.bottomSheet<Object>(
        const _NavAppSheet(forDefault: true),
        backgroundColor: Colors.transparent,
        isScrollControlled: true);
    if (picked is NavApp) await remember(picked);
    if (picked == _askEveryTime) await remember(null);
  }

  static const _askEveryTime = 'ask';
}

class _NavAppSheet extends StatefulWidget {
  const _NavAppSheet({this.forDefault = false});

  /// From the profile: choosing remembers it, with an "Ask every time" row.
  final bool forDefault;

  @override
  State<_NavAppSheet> createState() => _NavAppSheetState();
}

class _NavAppSheetState extends State<_NavAppSheet> {
  bool _remember = false;

  IconData _icon(NavApp app) => switch (app) {
        NavApp.googleMaps => PhosphorIconsFill.mapTrifold,
        NavApp.waze => PhosphorIconsFill.navigationArrow,
        NavApp.appleMaps => PhosphorIconsFill.compass,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 16 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: RiderColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.forDefault ? l10n.profileNavApp : l10n.navChooseTitle,
              style: rText(size: 17, weight: FontWeight.w800)),
          const SizedBox(height: 12),
          for (final app in NavApps.offered)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: PhosphorIcon(_icon(app), color: RiderColors.primary),
              title: Text(NavApps.label(app),
                  style: rText(size: 14.5, weight: FontWeight.w700)),
              onTap: () async {
                if (_remember && !widget.forDefault) {
                  await NavApps.remember(app);
                }
                AppNav.pop(app);
              },
            ),
          if (widget.forDefault)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: PhosphorIcon(PhosphorIconsRegular.question,
                  color: RiderColors.muted),
              title: Text(l10n.profileNavAsk,
                  style: rText(size: 14.5, weight: FontWeight.w700)),
              onTap: () => AppNav.pop<Object>(NavApps._askEveryTime),
            )
          else
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _remember,
              activeColor: RiderColors.primary,
              title: Text(l10n.navRemember,
                  style: rText(size: 13.5, weight: FontWeight.w600)),
              onChanged: (v) => setState(() => _remember = v ?? false),
            ),
        ],
      ),
    );
  }
}
