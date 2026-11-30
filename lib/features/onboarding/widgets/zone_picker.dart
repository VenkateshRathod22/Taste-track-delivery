import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';

/// Lets the rider pick the delivery zone they'll work in. Resolves to the
/// chosen zone, or null when dismissed.
Future<RiderZone?> showZonePicker(BuildContext context, {int? selectedId}) {
  return showModalBottomSheet<RiderZone>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: RiderColors.surface,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => _ZonePickerSheet(selectedId: selectedId),
  );
}

class _ZonePickerSheet extends StatefulWidget {
  const _ZonePickerSheet({this.selectedId});

  final int? selectedId;

  @override
  State<_ZonePickerSheet> createState() => _ZonePickerSheetState();
}

class _ZonePickerSheetState extends State<_ZonePickerSheet> {
  /// Zones rarely change during a session; keep the last good list so the
  /// sheet opens instantly the second time.
  static List<RiderZone>? _cache;

  List<RiderZone>? _zones = _cache;
  bool _failed = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final zones = await Get.find<RiderState>().repository.zones();
      _cache = zones;
      if (mounted) setState(() => _zones = zones);
    } catch (_) {
      if (mounted && _zones == null) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final zones = _zones;
    final query = _query.trim().toLowerCase();
    final visible = zones
        ?.where((z) =>
            query.isEmpty ||
            z.name.toLowerCase().contains(query) ||
            (z.city?.toLowerCase().contains(query) ?? false))
        .toList();

    Widget body;
    if (zones == null && !_failed) {
      body = Center(
          child: Padding(
        padding: const EdgeInsets.all(32),
        child: CircularProgressIndicator(color: RiderColors.primary),
      ));
    } else if (zones == null) {
      body = LoadErrorPage(onRetry: _load);
    } else if (zones.isEmpty) {
      body = _message(l10n.zoneEmpty);
    } else if (visible!.isEmpty) {
      body = _message(l10n.zoneNoMatch);
    } else {
      body = ListView.separated(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        itemCount: visible.length,
        separatorBuilder: (_, __) =>
            Divider(height: 1, color: RiderColors.border),
        itemBuilder: (_, i) {
          final zone = visible[i];
          final selected = zone.id == widget.selectedId;
          return ListTile(
            onTap: () => Navigator.of(context).pop(zone),
            leading: PhosphorIcon(PhosphorIconsRegular.mapPin,
                size: 20,
                color: selected ? RiderColors.primary : RiderColors.muted),
            title: Text(zone.name,
                style: rText(size: 14.5, weight: FontWeight.w700)),
            subtitle: zone.city == null
                ? null
                : Text(zone.city!,
                    style: rText(
                        size: 12,
                        weight: FontWeight.w500,
                        color: RiderColors.muted)),
            trailing: selected
                ? PhosphorIcon(PhosphorIconsFill.checkCircle,
                    size: 20, color: RiderColors.primary)
                : null,
          );
        },
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.75),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 4),
              child: Text(l10n.zonePickerTitle,
                  style: rText(size: 17, weight: FontWeight.w800)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 0, 22, 12),
              child: Text(l10n.zonePickerSubtitle,
                  style: rText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: RiderColors.muted)),
            ),
            if ((zones?.length ?? 0) > 6)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: TextField(
                  onChanged: (value) => setState(() => _query = value),
                  style: rText(size: 14),
                  decoration: InputDecoration(
                    hintText: l10n.zoneSearchHint,
                    hintStyle: rText(
                        size: 14,
                        weight: FontWeight.w500,
                        color: RiderColors.muted),
                    prefixIcon: Icon(Icons.search, color: RiderColors.muted),
                    filled: true,
                    fillColor: RiderColors.field,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none),
                  ),
                ),
              ),
            Flexible(child: body),
          ],
        ),
      ),
    );
  }

  Widget _message(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      child: Text(text,
          textAlign: TextAlign.center,
          style: rText(
              size: 13.5,
              weight: FontWeight.w500,
              color: RiderColors.muted,
              height: 1.45)),
    );
  }
}
