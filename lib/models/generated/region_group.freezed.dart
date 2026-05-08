// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../region_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegionGroupConfig {

 bool get enabled; GroupType get groupType; Map<String, bool> get regionEnabledMap; String get testUrl;
/// Create a copy of RegionGroupConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegionGroupConfigCopyWith<RegionGroupConfig> get copyWith => _$RegionGroupConfigCopyWithImpl<RegionGroupConfig>(this as RegionGroupConfig, _$identity);

  /// Serializes this RegionGroupConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegionGroupConfig&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.groupType, groupType) || other.groupType == groupType)&&const DeepCollectionEquality().equals(other.regionEnabledMap, regionEnabledMap)&&(identical(other.testUrl, testUrl) || other.testUrl == testUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,groupType,const DeepCollectionEquality().hash(regionEnabledMap),testUrl);

@override
String toString() {
  return 'RegionGroupConfig(enabled: $enabled, groupType: $groupType, regionEnabledMap: $regionEnabledMap, testUrl: $testUrl)';
}


}

/// @nodoc
abstract mixin class $RegionGroupConfigCopyWith<$Res>  {
  factory $RegionGroupConfigCopyWith(RegionGroupConfig value, $Res Function(RegionGroupConfig) _then) = _$RegionGroupConfigCopyWithImpl;
@useResult
$Res call({
 bool enabled, GroupType groupType, Map<String, bool> regionEnabledMap, String testUrl
});




}
/// @nodoc
class _$RegionGroupConfigCopyWithImpl<$Res>
    implements $RegionGroupConfigCopyWith<$Res> {
  _$RegionGroupConfigCopyWithImpl(this._self, this._then);

  final RegionGroupConfig _self;
  final $Res Function(RegionGroupConfig) _then;

/// Create a copy of RegionGroupConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? groupType = null,Object? regionEnabledMap = null,Object? testUrl = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,groupType: null == groupType ? _self.groupType : groupType // ignore: cast_nullable_to_non_nullable
as GroupType,regionEnabledMap: null == regionEnabledMap ? _self.regionEnabledMap : regionEnabledMap // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,testUrl: null == testUrl ? _self.testUrl : testUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RegionGroupConfig].
extension RegionGroupConfigPatterns on RegionGroupConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegionGroupConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegionGroupConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegionGroupConfig value)  $default,){
final _that = this;
switch (_that) {
case _RegionGroupConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegionGroupConfig value)?  $default,){
final _that = this;
switch (_that) {
case _RegionGroupConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  GroupType groupType,  Map<String, bool> regionEnabledMap,  String testUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegionGroupConfig() when $default != null:
return $default(_that.enabled,_that.groupType,_that.regionEnabledMap,_that.testUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  GroupType groupType,  Map<String, bool> regionEnabledMap,  String testUrl)  $default,) {final _that = this;
switch (_that) {
case _RegionGroupConfig():
return $default(_that.enabled,_that.groupType,_that.regionEnabledMap,_that.testUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  GroupType groupType,  Map<String, bool> regionEnabledMap,  String testUrl)?  $default,) {final _that = this;
switch (_that) {
case _RegionGroupConfig() when $default != null:
return $default(_that.enabled,_that.groupType,_that.regionEnabledMap,_that.testUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegionGroupConfig implements RegionGroupConfig {
  const _RegionGroupConfig({this.enabled = false, this.groupType = GroupType.Fallback, final  Map<String, bool> regionEnabledMap = const {}, this.testUrl = ''}): _regionEnabledMap = regionEnabledMap;
  factory _RegionGroupConfig.fromJson(Map<String, dynamic> json) => _$RegionGroupConfigFromJson(json);

@override@JsonKey() final  bool enabled;
@override@JsonKey() final  GroupType groupType;
 final  Map<String, bool> _regionEnabledMap;
@override@JsonKey() Map<String, bool> get regionEnabledMap {
  if (_regionEnabledMap is EqualUnmodifiableMapView) return _regionEnabledMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_regionEnabledMap);
}

@override@JsonKey() final  String testUrl;

/// Create a copy of RegionGroupConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegionGroupConfigCopyWith<_RegionGroupConfig> get copyWith => __$RegionGroupConfigCopyWithImpl<_RegionGroupConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegionGroupConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegionGroupConfig&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.groupType, groupType) || other.groupType == groupType)&&const DeepCollectionEquality().equals(other._regionEnabledMap, _regionEnabledMap)&&(identical(other.testUrl, testUrl) || other.testUrl == testUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,groupType,const DeepCollectionEquality().hash(_regionEnabledMap),testUrl);

@override
String toString() {
  return 'RegionGroupConfig(enabled: $enabled, groupType: $groupType, regionEnabledMap: $regionEnabledMap, testUrl: $testUrl)';
}


}

/// @nodoc
abstract mixin class _$RegionGroupConfigCopyWith<$Res> implements $RegionGroupConfigCopyWith<$Res> {
  factory _$RegionGroupConfigCopyWith(_RegionGroupConfig value, $Res Function(_RegionGroupConfig) _then) = __$RegionGroupConfigCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, GroupType groupType, Map<String, bool> regionEnabledMap, String testUrl
});




}
/// @nodoc
class __$RegionGroupConfigCopyWithImpl<$Res>
    implements _$RegionGroupConfigCopyWith<$Res> {
  __$RegionGroupConfigCopyWithImpl(this._self, this._then);

  final _RegionGroupConfig _self;
  final $Res Function(_RegionGroupConfig) _then;

/// Create a copy of RegionGroupConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? groupType = null,Object? regionEnabledMap = null,Object? testUrl = null,}) {
  return _then(_RegionGroupConfig(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,groupType: null == groupType ? _self.groupType : groupType // ignore: cast_nullable_to_non_nullable
as GroupType,regionEnabledMap: null == regionEnabledMap ? _self._regionEnabledMap : regionEnabledMap // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,testUrl: null == testUrl ? _self.testUrl : testUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
