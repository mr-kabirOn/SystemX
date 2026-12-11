import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/log.dart';
import '../../core/settings/settings.dart';
import '../../platform/platform.dart';
import '../tests/test_results.dart';

final backgroundApiProvider = Provider<BackgroundApi>((ref) => BackgroundApi());

/// A copy of a [BackgroundConfig] with some fields changed.
BackgroundConfig copyConfig(
  BackgroundConfig c, {
  bool? liveStatus,
  String? statusIcon,
  bool? chargeAlarm,
  int? chargeLimit,
  bool? batteryLow,
  int? lowLevel,
  bool? batteryHot,
  int? hotC,
  bool? chargingDone,
  bool? storageFull,
  int? storagePercent,
  bool? weeklySummary,
  bool? checkupReminder,
  bool? fahrenheit,
  int? lastCheckupMs,
  List<String>? liveItems,
  bool? overlay,
  List<String>? overlayItems,
  int? overlayOpacity,
  bool? overlayDark,
}) =>
    BackgroundConfig(
      liveStatus: liveStatus ?? c.liveStatus,
      statusIcon: statusIcon ?? c.statusIcon,
      chargeAlarm: chargeAlarm ?? c.chargeAlarm,
      chargeLimit: chargeLimit ?? c.chargeLimit,
      batteryLow: batteryLow ?? c.batteryLow,
      lowLevel: lowLevel ?? c.lowLevel,
      batteryHot: batteryHot ?? c.batteryHot,
      hotC: hotC ?? c.hotC,
      chargingDone: chargingDone ?? c.chargingDone,
      storageFull: storageFull ?? c.storageFull,
      storagePercent: storagePercent ?? c.storagePercent,
      weeklySummary: weeklySummary ?? c.weeklySummary,
      checkupReminder: checkupReminder ?? c.checkupReminder,
      fahrenheit: fahrenheit ?? c.fahrenheit,
      lastCheckupMs: lastCheckupMs ?? c.lastCheckupMs,
      liveItems: liveItems ?? c.liveItems,
      overlay: overlay ?? c.overlay,
      overlayItems: overlayItems ?? c.overlayItems,
      overlayOpacity: overlayOpacity ?? c.overlayOpacity,
      overlayDark: overlayDark ?? c.overlayDark,
    );

/// Whether [next] turns on something that [prev] had off (a switch, or a
/// live value), so notifications must be checked before saving it.
bool turnsOnNotifying(BackgroundConfig prev, BackgroundConfig next) {
  bool on(bool Function(BackgroundConfig) f) => f(next) && !f(prev);
  return on((c) => c.liveStatus) ||
      on((c) => c.overlay) ||
      on((c) => c.chargeAlarm) ||
      on((c) => c.batteryLow) ||
      on((c) => c.batteryHot) ||
      on((c) => c.chargingDone) ||
      on((c) => c.storageFull) ||
      on((c) => c.weeklySummary) ||
      on((c) => c.checkupReminder) ||
      next.liveStatus && next.liveItems.any((i) => !prev.liveItems.contains(i));
}

/// Whether any alert or live status needs notifications.
bool needsNotifications(BackgroundConfig c) =>
    c.liveStatus ||
    c.overlay ||
    c.chargeAlarm ||
    c.batteryLow ||
    c.batteryHot ||
    c.chargingDone ||
    c.storageFull ||
    c.weeklySummary ||
    c.checkupReminder;

/// The native background config. Keeps the temperature unit and the last
/// checkup time in sync, since widgets and alerts use them.
class BackgroundConfigNotifier extends AsyncNotifier<BackgroundConfig> {
  BackgroundApi get _api => ref.read(backgroundApiProvider);

  @override
  Future<BackgroundConfig> build() async {
    final c = await ref.watch(backgroundApiProvider).getConfig();
    // Android can change the config while the app is away: Stop in the live
    // status notification turns live status and the floating monitor off.
    final lifecycle = AppLifecycleListener(onResume: _reload);
    ref.onDispose(lifecycle.dispose);
    ref.listen(settingsProvider.select((s) => s.tempUnit), (_, u) {
      change((c) => copyConfig(c, fahrenheit: u == TempUnit.fahrenheit));
    });
    ref.listen(testHistoryProvider.select((h) => h.value?.lastCheckup?.at), (_, at) {
      if (at != null) change((c) => copyConfig(c, lastCheckupMs: at.millisecondsSinceEpoch));
    });
    final fahrenheit = ref.read(settingsProvider).tempUnit == TempUnit.fahrenheit;
    if (c.fahrenheit != fahrenheit) {
      final synced = copyConfig(c, fahrenheit: fahrenheit);
      await _safeSet(synced);
      return synced;
    }
    return c;
  }

  /// The config as Android has it now, or the one held here if that fails.
  Future<BackgroundConfig> _saved(BackgroundConfig held) async {
    try {
      return await _api.getConfig();
    } catch (e) {
      logDebug('could not read background config: $e');
      return held;
    }
  }

  Future<void> _reload() async {
    final held = state.value;
    if (held == null) return;
    final saved = await _saved(held);
    if (saved != state.value) state = AsyncData(saved);
  }

  Future<void> _safeSet(BackgroundConfig c) async {
    try {
      await _api.setConfig(c);
    } catch (e) {
      logDebug('could not save background config: $e');
    }
  }

  /// Applies [edit] and saves it natively (which starts or stops work).
  Future<BackgroundConfig> change(
      BackgroundConfig Function(BackgroundConfig c) edit) async {
    // Edit what Android has saved, not the copy held here: an older copy
    // would turn back on what the notification's Stop turned off.
    final current = await _saved(await future);
    final next = edit(current);
    state = AsyncData(next);
    await _safeSet(next);
    return next;
  }
}

final backgroundConfigProvider =
    AsyncNotifierProvider<BackgroundConfigNotifier, BackgroundConfig>(
        BackgroundConfigNotifier.new);

enum HistoryRange {
  day(Duration(hours: 24)),
  week(Duration(days: 7));

  const HistoryRange(this.span);
  final Duration span;
}

final historyProvider = FutureProvider.autoDispose
    .family<List<HistorySample>, HistoryRange>((ref, range) {
  final since = DateTime.now().subtract(range.span).millisecondsSinceEpoch;
  return ref.watch(backgroundApiProvider).history(since);
});

final sessionsProvider = FutureProvider.autoDispose<List<ChargeSession>>(
    (ref) => ref.watch(backgroundApiProvider).sessions(50));
