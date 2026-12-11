import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/permissions.dart';
import '../../core/settings/settings.dart';
import '../../core/theme/sx_colors.dart';
import '../../l10n/app_localizations.dart';
import '../../platform/platform.dart';
import '../../ui/sx_icons.dart';
import '../../ui/widgets/cards.dart';
import '../../ui/widgets/page_scaffold.dart';
import 'background.dart';

/// Live status and alerts. Each is off until the user turns it on; the
/// notification permission is asked at that moment, never at launch.
class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final sx = context.sx;
    final config = ref.watch(backgroundConfigProvider);
    // Without notifications nothing here can show, so switches read off.
    final allowed = ref.watch(notificationsAllowedProvider).value ?? true;
    final unit = ref.watch(settingsProvider.select((s) => s.tempUnit));

    return PageScaffold(
      title: l.alertsTitle,
      leading: const BackButton(),
      slivers: [
        ...config.when(
          loading: () => [
            const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
          ],
          error: (_, _) => [Box(Text(l.alertsUnavailable))],
          data: (c) {
            Future<void> set(BackgroundConfig Function(BackgroundConfig) edit) async {
              final next = edit(c);
              // Turning anything on checks notifications every time, even
              // when the config already says on: a switch that was on while
              // notifications were blocked never showed anything.
              if (turnsOnNotifying(allowed ? c : _allOff(c), next)) {
                final ok = await requestPermission(context, ref, AppPermission.notifications);
                if (!ok) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l.notificationsNeeded)));
                  }
                  return;
                }
              }
              await ref.read(backgroundConfigProvider.notifier).change(edit);
            }

            String deg(int c) => unit == TempUnit.fahrenheit ? '${(c * 9 / 5 + 32).round()} °F' : '$c °C';

            return [
              Box(Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(l.alertsIntro,
                    style: context.text.bodyMedium?.copyWith(color: sx.muted)),
              )),
              if (!allowed && needsNotifications(c))
                Box(NotificationsBlockedCard(onAllowed: () => set((c) => c))),
              SliverToBoxAdapter(child: SectionLabel(l.secLiveStatus)),
              Box(SxCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(children: [
                  SwitchListTile(
                    secondary: IconBadge(SxIcons.notifications, color: sx.accent, size: 36),
                    title: Text(l.liveStatus),
                    subtitle: Text(l.liveStatusSub),
                    value: allowed && c.liveStatus,
                    onChanged: (v) => set((c) => copyConfig(c, liveStatus: v)),
                  ),
                  if (allowed && c.liveStatus)
                    ItemPicker(
                      title: l.liveShows,
                      note: l.liveShowsNote,
                      options: {
                        'battery': l.metricBattery,
                        'temp': l.temperature,
                        'power': l.liPower,
                        'net': l.liSpeedMeter,
                        'ram': l.liRam,
                      },
                      subtitles: {'net': l.liSpeedMeterSub},
                      // One switch for the speed meter; the notification
                      // still shows download and upload as two values.
                      selected: liveChoices(c.liveItems),
                      onChanged: (v) => set((c) => copyConfig(c, liveItems: liveItemsFrom(v))),
                    ),
                  if (allowed && c.liveStatus)
                    _Chips<String>(
                      title: l.statusBarShows,
                      note: l.statusBarShowsNote,
                      value: c.statusIcon,
                      options: {
                        'net_speed': l.download,
                        'battery_level': l.metricBattery,
                        'battery_temp': l.temperature,
                      },
                      onChanged: (v) => set((c) => copyConfig(c, statusIcon: v)),
                    ),
                ]),
              )),
              SliverToBoxAdapter(child: SectionLabel(l.secBatteryAlerts)),
              Box(SxCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(children: [
                  SwitchListTile(
                    title: Text(l.chargeAlarm),
                    subtitle: Text(l.chargeAlarmSub(c.chargeLimit)),
                    value: allowed && c.chargeAlarm,
                    onChanged: (v) => set((c) => copyConfig(c, chargeAlarm: v)),
                  ),
                  if (allowed && c.chargeAlarm)
                    _Chips<int>(
                      title: l.notifyAt,
                      value: c.chargeLimit,
                      options: const {80: '80%', 85: '85%', 90: '90%', 100: '100%'},
                      onChanged: (v) => set((c) => copyConfig(c, chargeLimit: v)),
                    ),
                  const Divider(indent: 16, endIndent: 16),
                  SwitchListTile(
                    title: Text(l.chargingDone),
                    subtitle: Text(l.chargingDoneSub),
                    value: allowed && c.chargingDone,
                    onChanged: (v) => set((c) => copyConfig(c, chargingDone: v)),
                  ),
                  const Divider(indent: 16, endIndent: 16),
                  SwitchListTile(
                    title: Text(l.batteryLowAlert),
                    subtitle: Text(l.batteryLowSub(c.lowLevel)),
                    value: allowed && c.batteryLow,
                    onChanged: (v) => set((c) => copyConfig(c, batteryLow: v)),
                  ),
                  if (allowed && c.batteryLow)
                    _Chips<int>(
                      title: l.notifyAt,
                      value: c.lowLevel,
                      options: const {10: '10%', 15: '15%', 20: '20%', 30: '30%'},
                      onChanged: (v) => set((c) => copyConfig(c, lowLevel: v)),
                    ),
                  const Divider(indent: 16, endIndent: 16),
                  SwitchListTile(
                    title: Text(l.batteryHotAlert),
                    subtitle: Text(l.batteryHotSub(deg(c.hotC))),
                    value: allowed && c.batteryHot,
                    onChanged: (v) => set((c) => copyConfig(c, batteryHot: v)),
                  ),
                  if (allowed && c.batteryHot)
                    _Chips<int>(
                      title: l.notifyAt,
                      value: c.hotC,
                      options: {for (final t in const [40, 43, 45, 48]) t: deg(t)},
                      onChanged: (v) => set((c) => copyConfig(c, hotC: v)),
                    ),
                ]),
              )),
              SliverToBoxAdapter(child: SectionLabel(l.secStorageAlerts)),
              Box(SxCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(children: [
                  SwitchListTile(
                    title: Text(l.storageAlert),
                    subtitle: Text(l.storageAlertSub(c.storagePercent)),
                    value: allowed && c.storageFull,
                    onChanged: (v) => set((c) => copyConfig(c, storageFull: v)),
                  ),
                  if (allowed && c.storageFull)
                    _Chips<int>(
                      title: l.notifyAt,
                      value: c.storagePercent,
                      options: const {85: '85%', 90: '90%', 95: '95%'},
                      onChanged: (v) => set((c) => copyConfig(c, storagePercent: v)),
                    ),
                ]),
              )),
              SliverToBoxAdapter(child: SectionLabel(l.secSummaries)),
              Box(
                SxCard(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(children: [
                    SwitchListTile(
                      title: Text(l.weeklySummary),
                      subtitle: Text(l.weeklySummarySub),
                      value: allowed && c.weeklySummary,
                      onChanged: (v) => set((c) => copyConfig(c, weeklySummary: v)),
                    ),
                    const Divider(indent: 16, endIndent: 16),
                    SwitchListTile(
                      title: Text(l.checkupReminder),
                      subtitle: Text(l.checkupReminderSub),
                      value: allowed && c.checkupReminder,
                      onChanged: (v) => set((c) => copyConfig(c, checkupReminder: v)),
                    ),
                  ]),
                ),
              ),
              Box(
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(l.alertsFootnote,
                      style: context.text.bodySmall?.copyWith(color: sx.muted)),
                ),
                bottom: 0,
              ),
            ];
          },
        ),
      ],
    );
  }
}

/// Live notification values as the switches show them: download and upload
/// are one switch ("net"), though the notification shows them apart.
List<String> liveChoices(List<String> items) => <String>{
      for (final i in items)
        if (i == 'down' || i == 'up') 'net' else i,
    }.toList();

/// The notification values for the switches' [choices].
List<String> liveItemsFrom(List<String> choices) => [
      for (final c in choices) ...(c == 'net' ? const ['down', 'up'] : [c]),
    ];

/// Several values to show, each with its own switch; at least one stays
/// on (its switch is disabled). The result keeps the order of [options].
class ItemPicker extends StatelessWidget {
  const ItemPicker({
    super.key,
    required this.title,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.note,
    this.subtitles = const {},
  });

  final String title;
  final String? note;
  final Map<String, String> options;

  /// Optional second line under an option, by key.
  final Map<String, String> subtitles;
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  @override
  Widget build(BuildContext context) {
    final lastOn = selected.length == 1 ? selected.first : null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 4, 0, 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(title, style: context.text.labelLarge),
            if (note != null) ...[
              const SizedBox(height: 2),
              Text(note!, style: context.text.bodySmall),
            ],
          ]),
        ),
        for (final MapEntry(:key, value: label) in options.entries)
          SwitchListTile(
            dense: true,
            title: Text(label, style: context.text.bodyLarge),
            subtitle: subtitles[key] == null ? null : Text(subtitles[key]!, style: context.text.bodySmall),
            value: selected.contains(key),
            onChanged: key == lastOn
                ? null
                : (on) => onChanged([
                      for (final k in options.keys)
                        if (k == key ? on : selected.contains(k)) k,
                    ]),
          ),
      ]),
    );
  }
}

/// A labelled single choice. Segments share the width equally and never
/// re-wrap when the selection changes, so the card stays steady.
class _Chips<T> extends StatelessWidget {
  const _Chips({
    required this.title,
    required this.value,
    required this.options,
    required this.onChanged,
    this.note,
  });

  final String title;
  final T value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(title, style: context.text.labelLarge),
        if (note != null) ...[
          const SizedBox(height: 2),
          Text(note!, style: context.text.bodySmall),
        ],
        const SizedBox(height: 8),
        SegmentedButton<T>(
          showSelectedIcon: false,
          style: const ButtonStyle(visualDensity: VisualDensity.compact),
          segments: [
            for (final MapEntry(:key, value: label) in options.entries)
              ButtonSegment(
                value: key,
                label: FittedBox(fit: BoxFit.scaleDown, child: Text(label, maxLines: 1)),
              ),
          ],
          selected: {value},
          onSelectionChanged: (v) => onChanged(v.first),
        ),
      ]),
    );
  }
}

/// The live notification's choices in the order the Alerts page lists them.
const liveOrder = ['battery', 'temp', 'power', 'net', 'ram'];

/// Whether the live notification is showing internet speed.
bool speedMeterOn(BackgroundConfig c) =>
    c.liveStatus && c.liveItems.any((i) => i == 'down' || i == 'up');

/// Turns the internet speed meter in the live notification on or off, from
/// any page. Turning it on asks for notifications first and also puts the
/// download speed in the status bar; turning it off leaves the other live
/// values as they were (or turns the notification off if nothing is left).
Future<void> setSpeedMeter(BuildContext context, WidgetRef ref, bool on) async {
  final l = AppLocalizations.of(context);
  final c = await ref.read(backgroundConfigProvider.future);
  if (!context.mounted) return;
  if (on) {
    // Asked every time: the notification may be saved as on while Android
    // blocks it, and then nothing would show.
    final ok = await requestPermission(context, ref, AppPermission.notifications);
    if (!ok) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.notificationsNeeded)));
      }
      return;
    }
  }
  final others = [for (final i in c.liveItems) if (i != 'down' && i != 'up') i];
  await ref.read(backgroundConfigProvider.notifier).change((c) => on
      ? copyConfig(c,
          liveStatus: true,
          // Only the speed when the notification was off; otherwise added
          // to what it already shows.
          liveItems: c.liveStatus
              ? liveItemsFrom([
                  for (final o in liveOrder)
                    if (o == 'net' || liveChoices(c.liveItems).contains(o)) o,
                ])
              : const ['down', 'up'],
          statusIcon: 'net_speed')
      : copyConfig(c,
          liveStatus: others.isNotEmpty && c.liveStatus,
          liveItems: others.isEmpty ? const ['battery'] : others,
          statusIcon: c.statusIcon == 'net_speed' ? 'battery_level' : c.statusIcon));
}

/// [c] with every switch off, so asking about [turnsOnNotifying] treats
/// switches that are saved on, but blocked, as being turned on now.
BackgroundConfig _allOff(BackgroundConfig c) => copyConfig(c,
    liveStatus: false,
    overlay: false,
    chargeAlarm: false,
    batteryLow: false,
    batteryHot: false,
    chargingDone: false,
    storageFull: false,
    weeklySummary: false,
    checkupReminder: false);

/// Shown when notifications are blocked but something is set to show:
/// explains why nothing appears and asks again.
class NotificationsBlockedCard extends ConsumerWidget {
  const NotificationsBlockedCard({super.key, required this.onAllowed});

  /// Re-applies the saved settings once allowed, so they start right away.
  final VoidCallback onAllowed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final sx = context.sx;
    return SxCard(
      color: sx.warn.withValues(alpha: 0.12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.notifications_off_rounded, color: sx.warn),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.notifBlockedTitle, style: context.text.titleSmall),
            const SizedBox(height: 4),
            Text(l.notifBlockedBody, style: context.text.bodySmall),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: () async {
                if (await requestPermission(context, ref, AppPermission.notifications)) {
                  onAllowed();
                }
              },
              child: Text(l.notifAllow),
            ),
          ]),
        ),
      ]),
    );
  }
}
