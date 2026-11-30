import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../theme/rider_colors.dart';
import 'rider_ui.dart';

class RiderOnbHeader extends StatelessWidget {
  const RiderOnbHeader({
    super.key,
    required this.kicker,
    required this.title,
    required this.subtitle,
  });

  final String kicker;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kicker,
            style: rText(
                size: 12,
                weight: FontWeight.w700,
                color: RiderColors.primaryStrong,
                letterSpacing: 0.02 * 12),
          ),
          const SizedBox(height: 3),
          Text(title,
              style: rText(
                  size: 22,
                  weight: FontWeight.w800,
                  letterSpacing: -0.02 * 22)),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: rText(
                size: 13,
                weight: FontWeight.w500,
                color: RiderColors.muted,
                height: 1.45),
          ),
        ],
      ),
    );
  }
}

class RiderSteps5 extends StatelessWidget {
  const RiderSteps5({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
      child: Row(
        children: List.generate(5, (i) {
          final index = i + 1;
          final done = step > index;
          final on = step == index;
          return Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(end: i < 4 ? 5 : 0),
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: done || on ? RiderColors.primary : RiderColors.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class RiderField extends StatelessWidget {
  const RiderField({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: rText(
                  size: 12, weight: FontWeight.w700, color: RiderColors.muted)),
          const SizedBox(height: 7),
          child,
        ],
      ),
    );
  }
}

class RiderInput extends StatelessWidget {
  const RiderInput({
    super.key,
    this.controller,
    this.value,
    this.mono = false,
    this.readOnly = false,
    this.onChanged,
    this.keyboardType,
    this.hint,
  });

  final TextEditingController? controller;

  /// Shown when there is no [controller] — for read-only values.
  final String? value;
  final bool mono;
  final bool readOnly;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller ??
          (value != null ? TextEditingController(text: value) : null),
      readOnly: readOnly,
      onChanged: onChanged,
      keyboardType: keyboardType,
      // Numbers, phones, plates and account numbers read left-to-right even
      // in Arabic.
      textDirection: mono ? TextDirection.ltr : null,
      style: mono
          ? rMono(size: 14, weight: FontWeight.w600)
          : rText(size: 14, weight: FontWeight.w600),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            rText(size: 14, weight: FontWeight.w500, color: RiderColors.muted),
        filled: true,
        fillColor: readOnly ? RiderColors.field : RiderColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: RiderColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: RiderColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: RiderColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

class RiderVehicleChip extends StatelessWidget {
  const RiderVehicleChip({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // Minimum, not fixed: Arabic vehicle names are wider.
        constraints: const BoxConstraints(minWidth: 74),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? RiderColors.primarySoft : RiderColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: selected ? RiderColors.primary : RiderColors.border),
        ),
        child: Column(
          children: [
            PhosphorIcon(icon,
                size: 22,
                color: selected ? RiderColors.primaryStrong : RiderColors.ink),
            const SizedBox(height: 7),
            Text(
              label,
              style: rText(
                size: 13,
                weight: FontWeight.w700,
                color: selected ? RiderColors.primaryStrong : RiderColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RiderInfoBar extends StatelessWidget {
  const RiderInfoBar({
    super.key,
    required this.text,
    required this.icon,
    this.tinted = true,
  });

  final String text;
  final IconData icon;
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tinted ? RiderColors.primarySoft : RiderColors.field,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon,
              size: 18,
              color: tinted ? RiderColors.primary : RiderColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: rText(
                size: 12.5,
                weight: FontWeight.w600,
                color: tinted ? RiderColors.primaryStrong : RiderColors.ink,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RiderOnbScaffold extends StatelessWidget {
  const RiderOnbScaffold({
    super.key,
    required this.body,
    required this.footer,
  });

  final Widget body;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RiderColors.page,
      body: Column(
        children: [
          Expanded(child: body),
          footer,
        ],
      ),
    );
  }
}
