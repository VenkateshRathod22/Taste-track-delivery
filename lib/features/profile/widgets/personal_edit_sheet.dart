import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/onboarding_widgets.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../onboarding/onboarding_flow.dart';
import '../../onboarding/widgets/onb_widgets.dart';
import '../../onboarding/widgets/zone_picker.dart';

/// Name, email, city, delivery area and date of birth — editable at any
/// time, including after approval.
Future<void> showPersonalEditSheet(BuildContext context, RiderProfile profile) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: RiderColors.surface,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => _PersonalEditSheet(profile: profile),
  );
}

class _PersonalEditSheet extends StatefulWidget {
  const _PersonalEditSheet({required this.profile});

  final RiderProfile profile;

  @override
  State<_PersonalEditSheet> createState() => _PersonalEditSheetState();
}

class _PersonalEditSheetState extends State<_PersonalEditSheet> {
  late final _name = TextEditingController(text: widget.profile.name);
  late final _email = TextEditingController(text: widget.profile.email ?? '');
  late final _city = TextEditingController(text: widget.profile.city ?? '');
  late RiderZone? _zone = widget.profile.zoneId == null
      ? null
      : RiderZone(
          id: widget.profile.zoneId!, name: widget.profile.zoneName ?? '');
  late DateTime? _dateOfBirth = widget.profile.dateOfBirth;
  String? _emailError;
  String? _zoneError;
  bool _saving = false;
  bool _withdrawn = false;

  /// Withdraws the open zone change request (the rider keeps their zone).
  Future<void> _withdrawZoneChange() async {
    final state = Get.find<RiderState>();
    try {
      state.profile.value = await state.repository.cancelZoneChange();
      if (mounted) setState(() => _withdrawn = true);
    } catch (error) {
      RiderState.showError(error);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _city.dispose();
    super.dispose();
  }

  Future<void> _pickZone() async {
    final picked = await showZonePicker(context, selectedId: _zone?.id);
    if (picked != null && mounted) {
      setState(() {
        _zone = picked;
        _zoneError = null;
      });
    }
  }

  Future<void> _pickDate() async {
    final picked = await pickDateOfBirth(context, _dateOfBirth);
    if (picked != null && mounted) setState(() => _dateOfBirth = picked);
  }

  Future<void> _save() async {
    if (_saving) return;
    final l10n = context.l10n;
    final mail = _email.text.trim();
    setState(() {
      _emailError =
          mail.isNotEmpty && !isValidEmail(mail) ? l10n.onbEmailInvalid : null;
      _zoneError = _zone == null ? l10n.zoneRequired : null;
    });
    if (_name.text.trim().isEmpty || _city.text.trim().isEmpty) {
      RiderState.toast(l10n.onbFillRequired);
      return;
    }
    if (_emailError != null || _zoneError != null) return;

    setState(() => _saving = true);
    final state = Get.find<RiderState>();
    // After approval a new zone is a request an admin approves (the zone
    // itself doesn't change yet).
    final asksNewZone = widget.profile.isApproved &&
        _zone!.id != widget.profile.zoneId &&
        _zone!.id != widget.profile.pendingZoneChange?.zoneId;
    try {
      state.profile.value = await state.repository.updateProfile({
        'name': _name.text.trim(),
        'email': mail.isEmpty ? null : mail,
        'city': _city.text.trim(),
        'zone_id': _zone!.id,
        'date_of_birth': _dateOfBirth == null ? null : apiDate(_dateOfBirth!),
      });
      if (!mounted) return;
      Navigator.of(context).pop();
      RiderState.toast(
          asksNewZone ? l10n.profileZoneRequested : l10n.profile2Saved);
    } catch (error) {
      RiderState.showError(error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 20, bottom: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 0, 22, 14),
              child: Text(l10n.profile2EditTitle,
                  style: rText(size: 17, weight: FontWeight.w800)),
            ),
            RiderField(
                label: l10n.fieldFullName,
                child: OnbInput(
                    controller: _name,
                    maxLength: 160,
                    textCapitalization: TextCapitalization.words)),
            RiderField(
                label: l10n.fieldEmailOptional,
                child: OnbInput(
                  controller: _email,
                  ltr: true,
                  maxLength: 190,
                  keyboardType: TextInputType.emailAddress,
                  errorText: _emailError,
                  onChanged: (_) {
                    if (_emailError != null) {
                      setState(() => _emailError = null);
                    }
                  },
                )),
            RiderField(
                label: l10n.zoneLabel,
                child: OnbPickerField(
                    value: _zone?.name,
                    hint: l10n.zoneHint,
                    errorText: _zoneError,
                    onTap: _pickZone)),
            if (widget.profile.pendingZoneChange != null && !_withdrawn)
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 10),
                child: Row(
                  children: [
                    PhosphorIcon(PhosphorIconsRegular.hourglassMedium,
                        size: 16, color: RiderColors.warning),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                          l10n.profileZonePending(
                              widget.profile.pendingZoneChange!.zoneName),
                          style: rText(
                              size: 12.5,
                              weight: FontWeight.w600,
                              color: RiderColors.muted)),
                    ),
                    TextButton(
                      onPressed: _withdrawZoneChange,
                      child: Text(l10n.profileZoneWithdraw,
                          style: rText(
                              size: 12.5,
                              weight: FontWeight.w700,
                              color: RiderColors.primaryStrong)),
                    ),
                  ],
                ),
              ),
            RiderField(
                label: l10n.fieldCity,
                child: OnbInput(
                    controller: _city,
                    maxLength: 120,
                    textCapitalization: TextCapitalization.words)),
            RiderField(
                label: l10n.onbDateOfBirth,
                child: OnbPickerField(
                  value: _dateOfBirth == null
                      ? null
                      : formatDateOfBirth(context, _dateOfBirth!),
                  hint: l10n.onbDateOfBirthHint,
                  icon: PhosphorIconsRegular.calendarBlank,
                  onTap: _pickDate,
                )),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
              child: RiderPrimaryBtn(
                label: l10n.profile2Save,
                icon: PhosphorIconsBold.check,
                loading: _saving,
                onPressed: _save,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
