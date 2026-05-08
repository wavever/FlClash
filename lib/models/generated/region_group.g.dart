// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../region_group.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegionGroupConfig _$RegionGroupConfigFromJson(Map<String, dynamic> json) =>
    _RegionGroupConfig(
      enabled: json['enabled'] as bool? ?? false,
      groupType:
          $enumDecodeNullable(_$GroupTypeEnumMap, json['groupType']) ??
          GroupType.Fallback,
      regionEnabledMap:
          (json['regionEnabledMap'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as bool),
          ) ??
          const {},
      testUrl: json['testUrl'] as String? ?? '',
    );

Map<String, dynamic> _$RegionGroupConfigToJson(_RegionGroupConfig instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'groupType': _$GroupTypeEnumMap[instance.groupType]!,
      'regionEnabledMap': instance.regionEnabledMap,
      'testUrl': instance.testUrl,
    };

const _$GroupTypeEnumMap = {
  GroupType.Selector: 'Selector',
  GroupType.URLTest: 'URLTest',
  GroupType.Fallback: 'Fallback',
  GroupType.LoadBalance: 'LoadBalance',
  GroupType.Relay: 'Relay',
};
