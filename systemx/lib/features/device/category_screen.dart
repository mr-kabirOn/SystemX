import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../tools/related_tools.dart';
import '../../core/links.dart';
import '../../core/permissions.dart';
import '../../core/settings/settings.dart';
import '../../core/theme/sx_colors.dart';
import '../../core/theme/sx_type.dart';
import '../../l10n/app_localizations.dart';
import '../../platform/platform.dart';
import '../../ui/widgets/cards.dart';
import '../background/battery_health.dart';
import '../../ui/widgets/page_scaffold.dart';
import 'carriers.dart';
import 'device_data.dart';
import 'sensor_sheet.dart';
import 'share.dart';
import 'spec_sheets.dart';
import 'spec_view.dart';
import 'specs.dart';

/// Full specs for one category. Processor, memory and battery refresh live
/// while the screen is visible and the app is in the foreground.
class CategoryScreen extends ConsumerStatefulWidget {
  const CategoryScreen({super.key, required this.category});

  final DeviceCategory category;

  @override
  ConsumerState<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends ConsumerState<CategoryScreen> {
  Timer? _timer;
  late final AppLifecycleListener _lifecycle;

  bool get _live => const {
        DeviceCategory.processor,
        DeviceCategory.memory,
        DeviceCategory.battery,
      }.contains(widget.category);

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        _refresh();
        _start();
      },
      onPause: _stop,
    );
    _start();
  }

  void _start() {
    _stop();
    if (!_live) return;
    final rate = ref.read(settingsProvider).refreshRate;
    _timer = Timer.periodic(
        Duration(milliseconds: rate.millis), (_) => _refresh());
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  void _refresh() => ref.invalidate(categorySnapshotProvider(widget.category));

  @override
  void dispose() {
    _stop();
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _onAction(SpecAction action) =>
      runSpecAction(context, ref, action, onChanged: () {
        _refresh();
        ref.invalidate(fullSnapshotProvider);
      });

  @override
  Widget build(BuildContext context) {
    ref.listen(settingsProvider.select((s) => s.refreshRate), (_, _) => _start());
    final l = AppLocalizations.of(context);
    final c = widget.category;
    final snapshot = ref.watch(categorySnapshotProvider(c));
    final unit = ref.watch(settingsProvider.select((s) => s.tempUnit));
    final sections = switch (snapshot.value) {
      final snap? => SpecBuilder(l, tempUnit: unit).build(c, snap),
      null => const <SpecSection>[],
    };

    return PageScaffold(
      title: c.title(l),
      leading: const BackButton(),
      actions: [
        IconButton(
          tooltip: l.shareSpecs,
          icon: const Icon(Icons.share_outlined),
          onPressed: sections.isEmpty
              ? null
              : () => ref.read(shareTextProvider)(
                    specsToText(c.title(l), sections),
                    shareSubject(l, snapshot.value),
                  ),
        ),
      ],
      slivers: [
        ...snapshot.when(
          skipLoadingOnRefresh: true,
          loading: () => [
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 48),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
          ],
          error: (_, _) => [const Box(SpecsUnavailable())],
          data: (snap) {
            if (sections.isEmpty) return [const Box(SpecsUnavailable())];
            return [
              if (c == DeviceCategory.sim && snap.sim != null)
                _BalanceCard(sim: snap.sim!),
              if (c == DeviceCategory.battery) const Box(BatteryHealthTile()),
              SpecSections(sections: sections, onAction: _onAction),
              ...relatedToolSlivers(context, relatedToCategory(c)),
            ];
          },
        ),
      ],
    );
  }
}

/// Does what a spec row's action asks: opens settings, asks for a
/// permission (then calls [onChanged] so the sheet re-reads), shows a
/// sensor or opens the dialer. Shared by the device and live screens.
Future<void> runSpecAction(BuildContext context, WidgetRef ref, SpecAction action,
    {required VoidCallback onChanged}) async {
  switch (action) {
    case OpenSettings(:final action):
      await openSystemSettings(context, ref, action);
    case AskPermission(:final kind):
      final permission = AppPermission.byName(kind);
      if (permission == null) return;
      final status = await ref.read(permissionApiProvider).status(kind);
      if (!context.mounted) return;
      if (status == 'granted' && permission == AppPermission.location) {
        // Allowed already, so the name is hidden because Location is off.
        await openSystemSettings(context, ref, SettingsActions.location);
        return;
      }
      if (await requestPermission(context, ref, permission)) onChanged();
    case ShowSensor(:final sensor):
      await showSensorSheet(context, sensor);
    case Dial(:final code):
      await ref.read(deviceApiProvider).dial(code);
  }
}

/// Re-reads [category] when the app comes back to the front, so a change
/// made in Settings (Location turned on, a permission allowed) shows at once.
class RefreshOnResume extends ConsumerStatefulWidget {
  const RefreshOnResume({super.key, required this.category});

  final DeviceCategory category;

  @override
  ConsumerState<RefreshOnResume> createState() => _RefreshOnResumeState();
}

class _RefreshOnResumeState extends ConsumerState<RefreshOnResume> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(categorySnapshotProvider(widget.category)),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

/// Carrier codes (balance, internet, minutes, own number and more) for each
/// SIM, as a list: label on the left, code lined up on the right. Each row
/// opens the dialer with the code filled in. A SIM whose carrier isn't listed
/// gets the codes that work on any phone.
class _BalanceCard extends ConsumerWidget {
  const _BalanceCard({required this.sim});

  final SimInfo sim;

  /// Each SIM's carrier, or null with its name when the carrier isn't listed.
  List<(String name, Carrier? carrier)> get _sims {
    final found = <String, (String, Carrier?)>{};
    for (final card in sim.cards) {
      final mccMnc = card.mcc != null && card.mnc != null
          ? '${card.mcc}${card.mnc}'
          : null;
      final c = carrierFor(mccMnc: mccMnc, name: card.carrier);
      final name = c?.name ?? card.carrier ?? '';
      found.putIfAbsent(name, () => (name, c));
    }
    if (found.isEmpty && (sim.simOperator != null || sim.simOperatorName != null)) {
      final c = carrierFor(mccMnc: sim.simOperator, name: sim.simOperatorName);
      final name = c?.name ?? sim.simOperatorName ?? '';
      found[name] = (name, c);
    }
    return found.values.toList();
  }

  static String _label(AppLocalizations l, CodeKind k) => switch (k) {
        CodeKind.balance => l.codeBalance,
        CodeKind.internet => l.codeInternet,
        CodeKind.minutes => l.codeMinutes,
        CodeKind.sms => l.codeSms,
        CodeKind.ownNumber => l.codeOwnNumber,
        CodeKind.menu => l.codeMenu,
        CodeKind.emergency => l.codeEmergency,
        CodeKind.care => l.codeCare,
        CodeKind.imei => l.codeImei,
        CodeKind.sos => l.codeSos,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sims = _sims;
    if (sims.isEmpty) return const SliverToBoxAdapter();
    final l = AppLocalizations.of(context);
    final sx = context.sx;
    final api = ref.read(deviceApiProvider);
    // Universal codes are listed once, even with two unlisted SIMs.
    final groups = <(String, Carrier?)>[
      ...sims.where((s) => s.$2 != null),
      ...sims.where((s) => s.$2 == null).take(1),
    ];
    return Box(SxCard(
      padding: const EdgeInsets.fromLTRB(0, 18, 0, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.balanceTitle, style: context.text.titleMedium),
              const SizedBox(height: 4),
              Text(l.balanceBody, style: context.text.bodySmall?.copyWith(color: sx.muted)),
            ]),
          ),
          for (final (name, carrier) in groups) ...[
              const SizedBox(height: 14),
              if (name.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Eyebrow(name, color: sx.network),
                ),
              if (carrier == null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 0),
                  child: Text(l.codesUniversal, style: context.text.bodySmall),
                ),
              const SizedBox(height: 4),
              for (final (i, code) in (carrier?.codes ?? universalCodes).indexed) ...[
                if (i > 0) const Divider(height: 1, indent: 18, endIndent: 18),
                _CodeRow(
                  label: _label(l, code.kind),
                  code: code.code,
                  call: code.kind == CodeKind.care || code.kind == CodeKind.sos,
                  onTap: () => api.dial(code.code),
                ),
              ],
            ],
          if (AppLinks.feedbackEmail.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => api.openLink(
                      'mailto:${AppLinks.feedbackEmail}?subject=SystemX%20USSD%20code%20'
                      '${Uri.encodeComponent(sims.map((s) => s.$1).join(', '))}'),
                  child: Text(l.codesReport),
                ),
              ),
            ),
        ],
      ),
    ));
  }
}

/// One code: label left, code right in tabular figures, then a dial icon.
class _CodeRow extends StatelessWidget {
  const _CodeRow({required this.label, required this.code, required this.call, required this.onTap});

  final String label;
  final String code;
  final bool call;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final sx = context.sx;
    return Semantics(
      button: true,
      label: '$label, $code',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Row(children: [
              Expanded(child: Text(label, style: context.text.bodyLarge)),
              const SizedBox(width: 12),
              Text(code, style: SxText.readout(16, sx.accent)),
              const SizedBox(width: 12),
              Icon(call ? Icons.call_rounded : Icons.dialpad_rounded, size: 20, color: sx.accent),
            ]),
          ),
        ),
      ),
    );
  }
}
