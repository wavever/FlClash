import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/common/region_parser.dart';
import 'package:fl_clash/controller.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/config.dart';
import 'package:fl_clash/providers/database.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaml/yaml.dart' as yaml_lib;

class RegionGroupSettingView extends ConsumerStatefulWidget {
  const RegionGroupSettingView({super.key});

  @override
  ConsumerState<RegionGroupSettingView> createState() =>
      _RegionGroupSettingViewState();
}

class _RegionGroupSettingViewState extends ConsumerState<RegionGroupSettingView> {
  Map<String, List<String>> _regionMap = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadRegions();
  }

  Future<void> _loadRegions() async {
    final profiles = ref.read(profilesProvider);
    final directory = await appPath.profilesPath;
    final allProxies = <Map<String, dynamic>>[];

    for (final profile in profiles) {
      try {
        final file = File('$directory/${profile.id}.yaml');
        if (!await file.exists()) continue;
        final content = await file.readAsString();
        final doc = yaml_lib.loadYaml(content);
        if (doc == null || doc is! Map) continue;
        final proxies = doc['proxies'];
        if (proxies == null || proxies is! List) continue;
        for (final proxy in proxies) {
          if (proxy is! Map) continue;
          allProxies.add(Map<String, dynamic>.from(proxy));
        }
      } catch (_) {}
    }

    if (mounted) {
      setState(() {
        _regionMap = parseRegions(allProxies);
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(regionGroupSettingProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...generateSection(
            isFirst: true,
            title: appLocalizations.general,
            items: [
              ListItem(
                title: Text(appLocalizations.regionGroupsEnable),
                trailing: Switch(
                  value: config.enabled,
                  onChanged: (value) {
                    ref
                        .read(regionGroupSettingProvider.notifier)
                        .update((state) => state.copyWith(enabled: value));
                    appController.applyProfileDebounce();
                  },
                ),
              ),
            ],
          ),
          if (config.enabled) ...[
            ..._buildGroupTypeSetting(config),
            ..._buildRegionsList(config),
          ],
        ],
      ),
    );
  }

  List<Widget> _buildGroupTypeSetting(RegionGroupConfig config) {
    return generateSection(
      title: appLocalizations.regionGroupType,
      items: [
        SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          child: Consumer(
            builder: (_, ref, _) {
              final groupType = ref.watch(
                regionGroupSettingProvider.select((s) => s.groupType),
              );
              return Wrap(
                spacing: 16,
                children: [
                  SettingInfoCard(
                    Info(
                      label: appLocalizations.fallback,
                      iconData: Icons.swap_vert,
                    ),
                    isSelected: groupType == GroupType.Fallback,
                    onPressed: () {
                      ref
                          .read(regionGroupSettingProvider.notifier)
                          .update(
                            (state) =>
                                state.copyWith(groupType: GroupType.Fallback),
                          );
                      appController.applyProfileDebounce();
                    },
                  ),
                  SettingInfoCard(
                    Info(
                      label: 'URLTest',
                      iconData: Icons.speed,
                    ),
                    isSelected: groupType == GroupType.URLTest,
                    onPressed: () {
                      ref
                          .read(regionGroupSettingProvider.notifier)
                          .update(
                            (state) =>
                                state.copyWith(groupType: GroupType.URLTest),
                          );
                      appController.applyProfileDebounce();
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  List<Widget> _buildRegionsList(RegionGroupConfig config) {
    if (_loading) {
      return [
        const Padding(
          padding: EdgeInsets.all(32),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }

    if (_regionMap.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.all(32),
          child: Center(child: Text(appLocalizations.noData)),
        ),
      ];
    }

    final sortedCodes = _regionMap.keys.toList()..sort();

    return generateSection(
      title: appLocalizations.availableRegions,
      items: [
        for (final code in sortedCodes)
          ListItem(
            title: Text('${countryCodeToEmoji(code)} ${countryCodeToName(code)}'),
            subtitle: Text('$code · ${_regionMap[code]!.length} nodes'),
            trailing: Switch(
              value: config.regionEnabledMap[code] ?? false,
              onChanged: (value) {
                final newMap = Map<String, bool>.from(config.regionEnabledMap)
                  ..[code] = value;
                ref
                    .read(regionGroupSettingProvider.notifier)
                    .update((state) => state.copyWith(regionEnabledMap: newMap));
                appController.applyProfileDebounce();
              },
            ),
          ),
      ],
    );
  }
}
