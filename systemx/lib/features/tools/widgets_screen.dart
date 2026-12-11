import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/router.dart';
import '../../core/theme/sx_colors.dart';
import '../live/live_screens.dart' show LiveMetric;
import '../../l10n/app_localizations.dart';
import '../../platform/platform.dart';
import '../../ui/sx_icons.dart';
import '../../ui/widgets/cards.dart';
import '../../ui/widgets/page_scaffold.dart';
import 'shortcut_icon.dart';

/// The home-screen widgets, shortcuts to single tools, and the Quick
/// Settings tile, each with an Add button. Android places them when the launcher supports it; otherwise the
/// steps to add them by hand are shown.
class WidgetsScreen extends ConsumerWidget {
  const WidgetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final sx = context.sx;
    final api = ref.read(deviceApiProvider);

    Future<void> add(Future<bool> Function() request, String manual) async {
      var ok = false;
      try {
        ok = await request();
      } catch (_) {}
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(manual), duration: const Duration(seconds: 6)),
        );
      }
    }

    /// Pins a launcher shortcut that opens [route] inside the app.
    Future<void> shortcut(String id, String label, String route, IconData icon, Color color) =>
        add(() async => api.pinShortcut(
            id, label, 'systemx://open$route', await shortcutIconPng(icon, color)), l.wgManualShortcut);

    Widget row(IconData icon, Color color, String title, String body, VoidCallback onAdd) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
          child: Row(children: [
            IconBadge(icon, color: color, size: 40),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: context.text.titleSmall),
                const SizedBox(height: 2),
                Text(body, style: context.text.bodySmall),
              ]),
            ),
            const SizedBox(width: 8),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(72, 40)),
              onPressed: onAdd,
              child: Text(l.wgAdd),
            ),
          ]),
        );

    return PageScaffold(
      title: l.wgTitle,
      leading: const BackButton(),
      slivers: [
        Box(Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(l.wgBody, style: context.text.bodyMedium?.copyWith(color: sx.muted)),
        )),
        SliverToBoxAdapter(child: SectionLabel(l.wgSecWidgets)),
        Box(SxCard(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(children: [
            row(SxIcons.battery, sx.battery, l.wgSmall, l.wgSmallBody,
                () => add(() => api.pinWidget('small'), l.wgManualWidget)),
            const Divider(indent: 70, endIndent: 16),
            row(SxIcons.apps, sx.accent, l.wgMedium, l.wgMediumBody,
                () => add(() => api.pinWidget('medium'), l.wgManualWidget)),
            const Divider(indent: 70, endIndent: 16),
            row(Icons.grid_view_rounded, sx.network, l.wgTile, l.wgTileBody,
                () => add(api.addQuickTile, l.wgManualTile)),
          ]),
        )),
        SliverToBoxAdapter(child: SectionLabel(l.wgSecShortcuts)),
        Box(SxCard(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(children: [
            row(SxIcons.dataUsage, sx.network, l.wgScDataUsage, l.wgScDataUsageBody,
                () => shortcut('data_usage', l.wgScDataUsage, Routes.dataUsage,
                    SxIcons.dataUsage, const Color(0xFF33D1E5))),
            const Divider(indent: 70, endIndent: 16),
            row(SxIcons.speed, sx.network, l.wgScSpeed, l.wgScSpeedBody,
                () => shortcut('speed_meter', l.wgScSpeed, Routes.live(LiveMetric.network),
                    SxIcons.speed, const Color(0xFF33D1E5))),
            const Divider(indent: 70, endIndent: 16),
            row(SxIcons.sensors, sx.bad, l.wgScCompass, l.wgScCompassBody,
                () => shortcut('compass', l.wgScCompass, Routes.compass,
                    SxIcons.sensors, const Color(0xFFFF6B6F))),
          ]),
        )),
      ],
    );
  }
}
