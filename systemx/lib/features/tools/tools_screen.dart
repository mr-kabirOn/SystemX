import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router.dart';
import '../../core/theme/sx_colors.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/sx_icons.dart';
import '../../ui/widgets/cards.dart';
import '../../ui/widgets/page_scaffold.dart';
import '../live/live_screens.dart' show LiveMetric;

/// One tool on the Tools tab.
class ToolEntry {
  const ToolEntry(this.icon, this.color, this.label, this.route);

  final IconData icon;
  final Color color;
  final String label;
  final String route;
}

/// The Tools tab's sections, in order. Built from the context so labels
/// follow the language and colors the theme.
List<(String, List<ToolEntry>)> toolSections(AppLocalizations l, SxColors sx) => [
      (l.tsMonitor, [
        // The two most asked-for tools first, so they're easy to find. The
        // speed meter's page has its on/off switch under the live chart.
        ToolEntry(SxIcons.netSpeed, sx.network, l.liSpeedMeter, Routes.live(LiveMetric.network)),
        ToolEntry(SxIcons.floating, sx.accent, l.fmTitle, Routes.floating),
        ToolEntry(SxIcons.tabMonitorOn, sx.accent, l.monitorTitle, Routes.monitor),
        ToolEntry(SxIcons.notifications, sx.accent, l.tsLiveStatus, Routes.alerts),
        ToolEntry(SxIcons.widgets, sx.network, l.tsWidgets, Routes.widgets),
      ]),
      (l.tsCheck, [
        ToolEntry(SxIcons.security, sx.good, l.upTitle, Routes.usedPhone),
        ToolEntry(SxIcons.speed, sx.cpu, l.stTitle, Routes.stress),
        ToolEntry(SxIcons.display, sx.display, l.rrTitle, Routes.refreshRate),
        ToolEntry(SxIcons.touch, sx.accent, l.trTitle, Routes.touchRate),
      ]),
      (l.tsUsage, [
        ToolEntry(SxIcons.screenTime, sx.accent, l.stmTitle, Routes.screenTime),
        ToolEntry(SxIcons.dataUsage, sx.network, l.duTitle, Routes.dataUsage),
        ToolEntry(SxIcons.battery, sx.battery, l.bhTitle, Routes.batteryHealth),
        ToolEntry(SxIcons.charging, sx.battery, l.chargingSessions, Routes.sessions),
        ToolEntry(SxIcons.apps, sx.storage, l.appsTitle, Routes.apps),
      ]),
      (l.tsNetwork, [
        ToolEntry(SxIcons.network, sx.network, l.wifiMeter, Routes.wifiMeter),
        ToolEntry(SxIcons.globe, sx.network, l.ipTitle, Routes.ipLookup),
      ]),
      (l.tsMeasure, [
        ToolEntry(SxIcons.level, sx.good, l.mtLevel, Routes.level),
        ToolEntry(SxIcons.sensors, sx.bad, l.mtCompass, Routes.compass),
        ToolEntry(SxIcons.mic, sx.ram, l.mtSound, Routes.soundMeter),
        ToolEntry(SxIcons.brightness, sx.display, l.mtLight, Routes.lightMeter),
        ToolEntry(SxIcons.magnet, sx.cpu, l.mtMagnet, Routes.magnet),
      ]),
    ];

/// Every tool in one place, grouped like the sections above.
class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final sx = context.sx;
    return PageScaffold(
      title: l.toolsTitle,
      slivers: [
        for (final (title, tools) in toolSections(l, sx)) ...[
          SliverToBoxAdapter(child: SectionLabel(title)),
          // Rows instead of a fixed-height grid: each row is as tall as its
          // longest name, so one-line rows stay compact and long Bangla
          // names or a large font still fit.
          SliverLayoutBuilder(builder: (context, c) {
            const gap = 8.0;
            final cols = (c.crossAxisExtent / (100 + gap)).ceil().clamp(3, 6);
            final rows = [
              for (var i = 0; i < tools.length; i += cols)
                tools.sublist(i, (i + cols).clamp(0, tools.length)),
            ];
            return SliverList.separated(
              itemCount: rows.length,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, r) => IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (var i = 0; i < cols; i++) ...[
                    if (i > 0) const SizedBox(width: gap),
                    Expanded(
                      child: i < rows[r].length ? ToolTile(tool: rows[r][i]) : const SizedBox.shrink(),
                    ),
                  ],
                ]),
              ),
            );
          }),
        ],
      ],
    );
  }
}

/// A tool as its colored icon and name, like a launcher: no card, so short
/// names leave no empty box. Icons sit at the top so a row lines them up.
class ToolTile extends StatelessWidget {
  const ToolTile({super.key, required this.tool});

  final ToolEntry tool;

  @override
  Widget build(BuildContext context) => Semantics(
        label: tool.label,
        button: true,
        excludeSemantics: true,
        child: InkWell(
          onTap: () => context.push(tool.route),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(2, 8, 2, 8),
            child: Column(children: [
              IconBadge(tool.icon, color: tool.color, size: 52),
              const SizedBox(height: 8),
              Text(
                tool.label,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: context.text.labelSmall,
              ),
            ]),
          ),
        ),
      );
}
