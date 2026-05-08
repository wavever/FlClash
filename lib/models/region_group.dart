import 'package:fl_clash/enum/enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/region_group.freezed.dart';
part 'generated/region_group.g.dart';

const defaultRegionGroupConfig = RegionGroupConfig();

@freezed
abstract class RegionGroupConfig with _$RegionGroupConfig {
  const factory RegionGroupConfig({
    @Default(false) bool enabled,
    @Default(GroupType.Fallback) GroupType groupType,
    @Default({}) Map<String, bool> regionEnabledMap,
    @Default('') String testUrl,
  }) = _RegionGroupConfig;

  factory RegionGroupConfig.fromJson(Map<String, Object?> json) =>
      _$RegionGroupConfigFromJson(json);

  factory RegionGroupConfig.safeFromJson(Map<String, Object?>? json) {
    if (json == null) return defaultRegionGroupConfig;
    try {
      return RegionGroupConfig.fromJson(json);
    } catch (_) {
      return defaultRegionGroupConfig;
    }
  }
}
