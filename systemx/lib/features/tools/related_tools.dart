import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router.dart';
import '../../core/theme/sx_colors.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/widgets/cards.dart';
import '../../ui/widgets/page_scaffold.dart';
import '../device/device_data.dart';
import '../live/live_screens.dart' show LiveMetric;
import '../tests/test_catalog.dart';
import 'tools_screen.dart';

/// Tools that belong with a Home or Device page, so people find them where
/// they already are, not only on the Tools tab. Routes, in display order.
List<String> relatedToLive(LiveMetric m) => switch (m) {
      LiveMetric.cpu => [Routes.monitor, Routes.floating, Routes.stress],
      LiveMetric.battery => [Routes.batteryHealth, Routes.sessions, Routes.alerts],
      LiveMetric.network => [Routes.wifiMeter, Routes.dataUsage, Routes.ipLookup],
      LiveMetric.thermal => [Routes.stress, Routes.monitor, Routes.alerts],
    };

List<String> relatedToCategory(DeviceCategory c) => switch (c) {
      DeviceCategory.device => [Routes.usedPhone],
      DeviceCategory.processor => [Routes.stress, Routes.monitor, Routes.floating],
      DeviceCategory.memory => [Routes.apps, Routes.monitor, Routes.floating],
      DeviceCategory.storage => [Routes.apps, Routes.runTest(HwTest.storageSpeed)],
      DeviceCategory.battery => [Routes.batteryHealth, Routes.sessions, Routes.alerts],
      DeviceCategory.display => [
          Routes.refreshRate,
          Routes.touchRate,
          Routes.runTest(HwTest.deadPixels),
        ],
      DeviceCategory.network => [Routes.wifiMeter, Routes.dataUsage, Routes.ipLookup],
      DeviceCategory.sim => [Routes.dataUsage],
      DeviceCategory.sensors => [
          Routes.compass,
          Routes.level,
          Routes.lightMeter,
          Routes.magnet,
          Routes.soundMeter,
        ],
      _ => const [],
    };

/// A "Related tools" heading and a card of rows that open [routes]. Icons
/// and colors match the Tools tab. Empty when there is nothing to show.
List<Widget> relatedToolSlivers(BuildContext context, List<String> routes) {
  if (routes.isEmpty) return const [];
  final l = AppLocalizations.of(context);
  final sx = context.sx;
  final tools = {
    for (final (_, entries) in toolSections(l, sx))
      for (final t in entries) t.route: t,
  };
  String? subtitle(String route) => switch (route) {
        Routes.monitor => l.relMonitor,
        Routes.floating => l.relFloating,
        Routes.alerts => l.relAlerts,
        Routes.usedPhone => l.upEntryBody,
        Routes.stress => l.stEntryBody,
        Routes.refreshRate => l.rrEntryBody,
        Routes.touchRate => l.trEntryBody,
        Routes.screenTime => l.stmEntryBody,
        Routes.dataUsage => l.duEntryBody,
        Routes.batteryHealth => l.bhEntryBody,
        Routes.sessions => l.chargingSessionsSub,
        Routes.apps => l.appsEntryBody,
        Routes.wifiMeter => l.netToolWifi,
        Routes.ipLookup => l.netToolIp,
        Routes.level => l.relLevel,
        Routes.compass => l.relCompass,
        Routes.soundMeter => l.relSound,
        Routes.lightMeter => l.relLight,
        Routes.magnet => l.relMagnet,
        _ => null,
      };

  final rows = <(IconData, Color, String, String, String)>[];
  for (final route in routes) {
    final tool = tools[route];
    if (tool != null) {
      rows.add((tool.icon, tool.color, tool.label, subtitle(route) ?? '', route));
      continue;
    }
    // A single hardware test (dead pixels, storage speed).
    final test = route.startsWith('/test/') ? HwTest.byName(route.split('/').last) : null;
    if (test != null) {
      final sub = switch (test) {
        HwTest.storageSpeed => l.relStorageTest,
        HwTest.deadPixels => l.relDeadPixels,
        _ => '',
      };
      rows.add((test.icon, test.color(sx), test.title(l), sub, route));
    }
  }

  return [
    SliverToBoxAdapter(child: SectionLabel(l.relTools)),
    Box(SxCard(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(children: [
        for (final (i, (icon, color, title, sub, route)) in rows.indexed) ...[
          if (i > 0) const Divider(indent: 66, endIndent: 16),
          CategoryRow(
            icon: icon,
            color: color,
            title: title,
            subtitle: sub,
            onTap: () => context.push(route),
          ),
        ],
      ]),
    )),
  ];
}
