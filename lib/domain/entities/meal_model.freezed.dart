// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MealSuggestion {
  String get mealName => throw _privateConstructorUsedError;
  List<String> get ingredients => throw _privateConstructorUsedError;
  String get instructions => throw _privateConstructorUsedError;
  String get nutrition => throw _privateConstructorUsedError;
  String get healthBenefits => throw _privateConstructorUsedError;

  /// Create a copy of MealSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealSuggestionCopyWith<MealSuggestion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealSuggestionCopyWith<$Res> {
  factory $MealSuggestionCopyWith(
          MealSuggestion value, $Res Function(MealSuggestion) then) =
      _$MealSuggestionCopyWithImpl<$Res, MealSuggestion>;
  @useResult
  $Res call(
      {String mealName,
      List<String> ingredients,
      String instructions,
      String nutrition,
      String healthBenefits});
}

/// @nodoc
class _$MealSuggestionCopyWithImpl<$Res, $Val extends MealSuggestion>
    implements $MealSuggestionCopyWith<$Res> {
  _$MealSuggestionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealName = null,
    Object? ingredients = null,
    Object? instructions = null,
    Object? nutrition = null,
    Object? healthBenefits = null,
  }) {
    return _then(_value.copyWith(
      mealName: null == mealName
          ? _value.mealName
          : mealName // ignore: cast_nullable_to_non_nullable
              as String,
      ingredients: null == ingredients
          ? _value.ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<String>,
      instructions: null == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String,
      nutrition: null == nutrition
          ? _value.nutrition
          : nutrition // ignore: cast_nullable_to_non_nullable
              as String,
      healthBenefits: null == healthBenefits
          ? _value.healthBenefits
          : healthBenefits // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MealSuggestionImplCopyWith<$Res>
    implements $MealSuggestionCopyWith<$Res> {
  factory _$$MealSuggestionImplCopyWith(_$MealSuggestionImpl value,
          $Res Function(_$MealSuggestionImpl) then) =
      __$$MealSuggestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String mealName,
      List<String> ingredients,
      String instructions,
      String nutrition,
      String healthBenefits});
}

/// @nodoc
class __$$MealSuggestionImplCopyWithImpl<$Res>
    extends _$MealSuggestionCopyWithImpl<$Res, _$MealSuggestionImpl>
    implements _$$MealSuggestionImplCopyWith<$Res> {
  __$$MealSuggestionImplCopyWithImpl(
      _$MealSuggestionImpl _value, $Res Function(_$MealSuggestionImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealName = null,
    Object? ingredients = null,
    Object? instructions = null,
    Object? nutrition = null,
    Object? healthBenefits = null,
  }) {
    return _then(_$MealSuggestionImpl(
      mealName: null == mealName
          ? _value.mealName
          : mealName // ignore: cast_nullable_to_non_nullable
              as String,
      ingredients: null == ingredients
          ? _value._ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<String>,
      instructions: null == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String,
      nutrition: null == nutrition
          ? _value.nutrition
          : nutrition // ignore: cast_nullable_to_non_nullable
              as String,
      healthBenefits: null == healthBenefits
          ? _value.healthBenefits
          : healthBenefits // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$MealSuggestionImpl implements _MealSuggestion {
  const _$MealSuggestionImpl(
      {required this.mealName,
      required final List<String> ingredients,
      required this.instructions,
      required this.nutrition,
      required this.healthBenefits})
      : _ingredients = ingredients;

  @override
  final String mealName;
  final List<String> _ingredients;
  @override
  List<String> get ingredients {
    if (_ingredients is EqualUnmodifiableListView) return _ingredients;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ingredients);
  }

  @override
  final String instructions;
  @override
  final String nutrition;
  @override
  final String healthBenefits;

  @override
  String toString() {
    return 'MealSuggestion(mealName: $mealName, ingredients: $ingredients, instructions: $instructions, nutrition: $nutrition, healthBenefits: $healthBenefits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealSuggestionImpl &&
            (identical(other.mealName, mealName) ||
                other.mealName == mealName) &&
            const DeepCollectionEquality()
                .equals(other._ingredients, _ingredients) &&
            (identical(other.instructions, instructions) ||
                other.instructions == instructions) &&
            (identical(other.nutrition, nutrition) ||
                other.nutrition == nutrition) &&
            (identical(other.healthBenefits, healthBenefits) ||
                other.healthBenefits == healthBenefits));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      mealName,
      const DeepCollectionEquality().hash(_ingredients),
      instructions,
      nutrition,
      healthBenefits);

  /// Create a copy of MealSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealSuggestionImplCopyWith<_$MealSuggestionImpl> get copyWith =>
      __$$MealSuggestionImplCopyWithImpl<_$MealSuggestionImpl>(
          this, _$identity);
}

abstract class _MealSuggestion implements MealSuggestion {
  const factory _MealSuggestion(
      {required final String mealName,
      required final List<String> ingredients,
      required final String instructions,
      required final String nutrition,
      required final String healthBenefits}) = _$MealSuggestionImpl;

  @override
  String get mealName;
  @override
  List<String> get ingredients;
  @override
  String get instructions;
  @override
  String get nutrition;
  @override
  String get healthBenefits;

  /// Create a copy of MealSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealSuggestionImplCopyWith<_$MealSuggestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ParsedMealResponse {
  List<MealSuggestion> get meals => throw _privateConstructorUsedError;
  String get rawResponse => throw _privateConstructorUsedError;

  /// Create a copy of ParsedMealResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParsedMealResponseCopyWith<ParsedMealResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParsedMealResponseCopyWith<$Res> {
  factory $ParsedMealResponseCopyWith(
          ParsedMealResponse value, $Res Function(ParsedMealResponse) then) =
      _$ParsedMealResponseCopyWithImpl<$Res, ParsedMealResponse>;
  @useResult
  $Res call({List<MealSuggestion> meals, String rawResponse});
}

/// @nodoc
class _$ParsedMealResponseCopyWithImpl<$Res, $Val extends ParsedMealResponse>
    implements $ParsedMealResponseCopyWith<$Res> {
  _$ParsedMealResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParsedMealResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meals = null,
    Object? rawResponse = null,
  }) {
    return _then(_value.copyWith(
      meals: null == meals
          ? _value.meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<MealSuggestion>,
      rawResponse: null == rawResponse
          ? _value.rawResponse
          : rawResponse // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParsedMealResponseImplCopyWith<$Res>
    implements $ParsedMealResponseCopyWith<$Res> {
  factory _$$ParsedMealResponseImplCopyWith(_$ParsedMealResponseImpl value,
          $Res Function(_$ParsedMealResponseImpl) then) =
      __$$ParsedMealResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<MealSuggestion> meals, String rawResponse});
}

/// @nodoc
class __$$ParsedMealResponseImplCopyWithImpl<$Res>
    extends _$ParsedMealResponseCopyWithImpl<$Res, _$ParsedMealResponseImpl>
    implements _$$ParsedMealResponseImplCopyWith<$Res> {
  __$$ParsedMealResponseImplCopyWithImpl(_$ParsedMealResponseImpl _value,
      $Res Function(_$ParsedMealResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParsedMealResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meals = null,
    Object? rawResponse = null,
  }) {
    return _then(_$ParsedMealResponseImpl(
      meals: null == meals
          ? _value._meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<MealSuggestion>,
      rawResponse: null == rawResponse
          ? _value.rawResponse
          : rawResponse // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ParsedMealResponseImpl implements _ParsedMealResponse {
  const _$ParsedMealResponseImpl(
      {required final List<MealSuggestion> meals, required this.rawResponse})
      : _meals = meals;

  final List<MealSuggestion> _meals;
  @override
  List<MealSuggestion> get meals {
    if (_meals is EqualUnmodifiableListView) return _meals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_meals);
  }

  @override
  final String rawResponse;

  @override
  String toString() {
    return 'ParsedMealResponse(meals: $meals, rawResponse: $rawResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParsedMealResponseImpl &&
            const DeepCollectionEquality().equals(other._meals, _meals) &&
            (identical(other.rawResponse, rawResponse) ||
                other.rawResponse == rawResponse));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_meals), rawResponse);

  /// Create a copy of ParsedMealResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParsedMealResponseImplCopyWith<_$ParsedMealResponseImpl> get copyWith =>
      __$$ParsedMealResponseImplCopyWithImpl<_$ParsedMealResponseImpl>(
          this, _$identity);
}

abstract class _ParsedMealResponse implements ParsedMealResponse {
  const factory _ParsedMealResponse(
      {required final List<MealSuggestion> meals,
      required final String rawResponse}) = _$ParsedMealResponseImpl;

  @override
  List<MealSuggestion> get meals;
  @override
  String get rawResponse;

  /// Create a copy of ParsedMealResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParsedMealResponseImplCopyWith<_$ParsedMealResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
