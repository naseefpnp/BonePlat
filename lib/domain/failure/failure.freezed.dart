// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MainFailure {
  String? get error => throw _privateConstructorUsedError;
  Map<dynamic, dynamic> get messages => throw _privateConstructorUsedError;
  dynamic get dump => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)
        clientFailures,
    required TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)
        serverFailures,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        clientFailures,
    TResult? Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        serverFailures,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        clientFailures,
    TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        serverFailures,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_clientFailures value) clientFailures,
    required TResult Function(_serverFailures value) serverFailures,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_clientFailures value)? clientFailures,
    TResult? Function(_serverFailures value)? serverFailures,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_clientFailures value)? clientFailures,
    TResult Function(_serverFailures value)? serverFailures,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MainFailureCopyWith<MainFailure> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MainFailureCopyWith<$Res> {
  factory $MainFailureCopyWith(
          MainFailure value, $Res Function(MainFailure) then) =
      _$MainFailureCopyWithImpl<$Res, MainFailure>;
  @useResult
  $Res call({String? error, Map<dynamic, dynamic> messages, dynamic dump});
}

/// @nodoc
class _$MainFailureCopyWithImpl<$Res, $Val extends MainFailure>
    implements $MainFailureCopyWith<$Res> {
  _$MainFailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? messages = null,
    Object? dump = freezed,
  }) {
    return _then(_value.copyWith(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      messages: null == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as Map<dynamic, dynamic>,
      dump: freezed == dump
          ? _value.dump
          : dump // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$clientFailuresImplCopyWith<$Res>
    implements $MainFailureCopyWith<$Res> {
  factory _$$clientFailuresImplCopyWith(_$clientFailuresImpl value,
          $Res Function(_$clientFailuresImpl) then) =
      __$$clientFailuresImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? error, Map<dynamic, dynamic> messages, dynamic dump});
}

/// @nodoc
class __$$clientFailuresImplCopyWithImpl<$Res>
    extends _$MainFailureCopyWithImpl<$Res, _$clientFailuresImpl>
    implements _$$clientFailuresImplCopyWith<$Res> {
  __$$clientFailuresImplCopyWithImpl(
      _$clientFailuresImpl _value, $Res Function(_$clientFailuresImpl) _then)
      : super(_value, _then);

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? messages = null,
    Object? dump = freezed,
  }) {
    return _then(_$clientFailuresImpl(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as Map<dynamic, dynamic>,
      dump: freezed == dump
          ? _value.dump
          : dump // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc

class _$clientFailuresImpl implements _clientFailures {
  _$clientFailuresImpl(
      {this.error = "oops, Something went wrong,try again",
      final Map<dynamic, dynamic> messages = const {},
      this.dump = null})
      : _messages = messages;

  @override
  @JsonKey()
  final String? error;
  final Map<dynamic, dynamic> _messages;
  @override
  @JsonKey()
  Map<dynamic, dynamic> get messages {
    if (_messages is EqualUnmodifiableMapView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_messages);
  }

  @override
  @JsonKey()
  final dynamic dump;

  @override
  String toString() {
    return 'MainFailure.clientFailures(error: $error, messages: $messages, dump: $dump)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$clientFailuresImpl &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            const DeepCollectionEquality().equals(other.dump, dump));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      error,
      const DeepCollectionEquality().hash(_messages),
      const DeepCollectionEquality().hash(dump));

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$clientFailuresImplCopyWith<_$clientFailuresImpl> get copyWith =>
      __$$clientFailuresImplCopyWithImpl<_$clientFailuresImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)
        clientFailures,
    required TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)
        serverFailures,
  }) {
    return clientFailures(error, messages, dump);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        clientFailures,
    TResult? Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        serverFailures,
  }) {
    return clientFailures?.call(error, messages, dump);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        clientFailures,
    TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        serverFailures,
    required TResult orElse(),
  }) {
    if (clientFailures != null) {
      return clientFailures(error, messages, dump);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_clientFailures value) clientFailures,
    required TResult Function(_serverFailures value) serverFailures,
  }) {
    return clientFailures(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_clientFailures value)? clientFailures,
    TResult? Function(_serverFailures value)? serverFailures,
  }) {
    return clientFailures?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_clientFailures value)? clientFailures,
    TResult Function(_serverFailures value)? serverFailures,
    required TResult orElse(),
  }) {
    if (clientFailures != null) {
      return clientFailures(this);
    }
    return orElse();
  }
}

abstract class _clientFailures implements MainFailure {
  factory _clientFailures(
      {final String? error,
      final Map<dynamic, dynamic> messages,
      final dynamic dump}) = _$clientFailuresImpl;

  @override
  String? get error;
  @override
  Map<dynamic, dynamic> get messages;
  @override
  dynamic get dump;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$clientFailuresImplCopyWith<_$clientFailuresImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$serverFailuresImplCopyWith<$Res>
    implements $MainFailureCopyWith<$Res> {
  factory _$$serverFailuresImplCopyWith(_$serverFailuresImpl value,
          $Res Function(_$serverFailuresImpl) then) =
      __$$serverFailuresImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? error, Map<dynamic, dynamic> messages, dynamic dump});
}

/// @nodoc
class __$$serverFailuresImplCopyWithImpl<$Res>
    extends _$MainFailureCopyWithImpl<$Res, _$serverFailuresImpl>
    implements _$$serverFailuresImplCopyWith<$Res> {
  __$$serverFailuresImplCopyWithImpl(
      _$serverFailuresImpl _value, $Res Function(_$serverFailuresImpl) _then)
      : super(_value, _then);

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? messages = null,
    Object? dump = freezed,
  }) {
    return _then(_$serverFailuresImpl(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as Map<dynamic, dynamic>,
      dump: freezed == dump
          ? _value.dump
          : dump // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc

class _$serverFailuresImpl implements _serverFailures {
  _$serverFailuresImpl(
      {this.error = "oops, Something went wrong,try again",
      final Map<dynamic, dynamic> messages = const {},
      this.dump = null})
      : _messages = messages;

  @override
  @JsonKey()
  final String? error;
  final Map<dynamic, dynamic> _messages;
  @override
  @JsonKey()
  Map<dynamic, dynamic> get messages {
    if (_messages is EqualUnmodifiableMapView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_messages);
  }

  @override
  @JsonKey()
  final dynamic dump;

  @override
  String toString() {
    return 'MainFailure.serverFailures(error: $error, messages: $messages, dump: $dump)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$serverFailuresImpl &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            const DeepCollectionEquality().equals(other.dump, dump));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      error,
      const DeepCollectionEquality().hash(_messages),
      const DeepCollectionEquality().hash(dump));

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$serverFailuresImplCopyWith<_$serverFailuresImpl> get copyWith =>
      __$$serverFailuresImplCopyWithImpl<_$serverFailuresImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)
        clientFailures,
    required TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)
        serverFailures,
  }) {
    return serverFailures(error, messages, dump);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        clientFailures,
    TResult? Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        serverFailures,
  }) {
    return serverFailures?.call(error, messages, dump);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        clientFailures,
    TResult Function(
            String? error, Map<dynamic, dynamic> messages, dynamic dump)?
        serverFailures,
    required TResult orElse(),
  }) {
    if (serverFailures != null) {
      return serverFailures(error, messages, dump);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_clientFailures value) clientFailures,
    required TResult Function(_serverFailures value) serverFailures,
  }) {
    return serverFailures(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_clientFailures value)? clientFailures,
    TResult? Function(_serverFailures value)? serverFailures,
  }) {
    return serverFailures?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_clientFailures value)? clientFailures,
    TResult Function(_serverFailures value)? serverFailures,
    required TResult orElse(),
  }) {
    if (serverFailures != null) {
      return serverFailures(this);
    }
    return orElse();
  }
}

abstract class _serverFailures implements MainFailure {
  factory _serverFailures(
      {final String? error,
      final Map<dynamic, dynamic> messages,
      final dynamic dump}) = _$serverFailuresImpl;

  @override
  String? get error;
  @override
  Map<dynamic, dynamic> get messages;
  @override
  dynamic get dump;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$serverFailuresImplCopyWith<_$serverFailuresImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
