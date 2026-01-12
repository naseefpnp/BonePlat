// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_generation_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MealGenerationState {
  bool get isGenerating => throw _privateConstructorUsedError;
  List<MealSuggestion> get generatedMeals => throw _privateConstructorUsedError;
  String get rawMealResponse => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  double get progress => throw _privateConstructorUsedError;
  List<String> get ingredients => throw _privateConstructorUsedError;

  /// Create a copy of MealGenerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealGenerationStateCopyWith<MealGenerationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealGenerationStateCopyWith<$Res> {
  factory $MealGenerationStateCopyWith(
          MealGenerationState value, $Res Function(MealGenerationState) then) =
      _$MealGenerationStateCopyWithImpl<$Res, MealGenerationState>;
  @useResult
  $Res call(
      {bool isGenerating,
      List<MealSuggestion> generatedMeals,
      String rawMealResponse,
      String errorMessage,
      double progress,
      List<String> ingredients});
}

/// @nodoc
class _$MealGenerationStateCopyWithImpl<$Res, $Val extends MealGenerationState>
    implements $MealGenerationStateCopyWith<$Res> {
  _$MealGenerationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealGenerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGenerating = null,
    Object? generatedMeals = null,
    Object? rawMealResponse = null,
    Object? errorMessage = null,
    Object? progress = null,
    Object? ingredients = null,
  }) {
    return _then(_value.copyWith(
      isGenerating: null == isGenerating
          ? _value.isGenerating
          : isGenerating // ignore: cast_nullable_to_non_nullable
              as bool,
      generatedMeals: null == generatedMeals
          ? _value.generatedMeals
          : generatedMeals // ignore: cast_nullable_to_non_nullable
              as List<MealSuggestion>,
      rawMealResponse: null == rawMealResponse
          ? _value.rawMealResponse
          : rawMealResponse // ignore: cast_nullable_to_non_nullable
              as String,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as double,
      ingredients: null == ingredients
          ? _value.ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MealGenerationStateImplCopyWith<$Res>
    implements $MealGenerationStateCopyWith<$Res> {
  factory _$$MealGenerationStateImplCopyWith(_$MealGenerationStateImpl value,
          $Res Function(_$MealGenerationStateImpl) then) =
      __$$MealGenerationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isGenerating,
      List<MealSuggestion> generatedMeals,
      String rawMealResponse,
      String errorMessage,
      double progress,
      List<String> ingredients});
}

/// @nodoc
class __$$MealGenerationStateImplCopyWithImpl<$Res>
    extends _$MealGenerationStateCopyWithImpl<$Res, _$MealGenerationStateImpl>
    implements _$$MealGenerationStateImplCopyWith<$Res> {
  __$$MealGenerationStateImplCopyWithImpl(_$MealGenerationStateImpl _value,
      $Res Function(_$MealGenerationStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealGenerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGenerating = null,
    Object? generatedMeals = null,
    Object? rawMealResponse = null,
    Object? errorMessage = null,
    Object? progress = null,
    Object? ingredients = null,
  }) {
    return _then(_$MealGenerationStateImpl(
      isGenerating: null == isGenerating
          ? _value.isGenerating
          : isGenerating // ignore: cast_nullable_to_non_nullable
              as bool,
      generatedMeals: null == generatedMeals
          ? _value._generatedMeals
          : generatedMeals // ignore: cast_nullable_to_non_nullable
              as List<MealSuggestion>,
      rawMealResponse: null == rawMealResponse
          ? _value.rawMealResponse
          : rawMealResponse // ignore: cast_nullable_to_non_nullable
              as String,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as double,
      ingredients: null == ingredients
          ? _value._ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$MealGenerationStateImpl implements _MealGenerationState {
  const _$MealGenerationStateImpl(
      {this.isGenerating = false,
      final List<MealSuggestion> generatedMeals = const [],
      this.rawMealResponse = '',
      this.errorMessage = '',
      this.progress = 0.0,
      final List<String> ingredients = const []})
      : _generatedMeals = generatedMeals,
        _ingredients = ingredients;

  @override
  @JsonKey()
  final bool isGenerating;
  final List<MealSuggestion> _generatedMeals;
  @override
  @JsonKey()
  List<MealSuggestion> get generatedMeals {
    if (_generatedMeals is EqualUnmodifiableListView) return _generatedMeals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_generatedMeals);
  }

  @override
  @JsonKey()
  final String rawMealResponse;
  @override
  @JsonKey()
  final String errorMessage;
  @override
  @JsonKey()
  final double progress;
  final List<String> _ingredients;
  @override
  @JsonKey()
  List<String> get ingredients {
    if (_ingredients is EqualUnmodifiableListView) return _ingredients;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ingredients);
  }

  @override
  String toString() {
    return 'MealGenerationState(isGenerating: $isGenerating, generatedMeals: $generatedMeals, rawMealResponse: $rawMealResponse, errorMessage: $errorMessage, progress: $progress, ingredients: $ingredients)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealGenerationStateImpl &&
            (identical(other.isGenerating, isGenerating) ||
                other.isGenerating == isGenerating) &&
            const DeepCollectionEquality()
                .equals(other._generatedMeals, _generatedMeals) &&
            (identical(other.rawMealResponse, rawMealResponse) ||
                other.rawMealResponse == rawMealResponse) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            const DeepCollectionEquality()
                .equals(other._ingredients, _ingredients));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isGenerating,
      const DeepCollectionEquality().hash(_generatedMeals),
      rawMealResponse,
      errorMessage,
      progress,
      const DeepCollectionEquality().hash(_ingredients));

  /// Create a copy of MealGenerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealGenerationStateImplCopyWith<_$MealGenerationStateImpl> get copyWith =>
      __$$MealGenerationStateImplCopyWithImpl<_$MealGenerationStateImpl>(
          this, _$identity);
}

abstract class _MealGenerationState implements MealGenerationState {
  const factory _MealGenerationState(
      {final bool isGenerating,
      final List<MealSuggestion> generatedMeals,
      final String rawMealResponse,
      final String errorMessage,
      final double progress,
      final List<String> ingredients}) = _$MealGenerationStateImpl;

  @override
  bool get isGenerating;
  @override
  List<MealSuggestion> get generatedMeals;
  @override
  String get rawMealResponse;
  @override
  String get errorMessage;
  @override
  double get progress;
  @override
  List<String> get ingredients;

  /// Create a copy of MealGenerationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealGenerationStateImplCopyWith<_$MealGenerationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
