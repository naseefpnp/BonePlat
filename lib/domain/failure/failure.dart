import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
class MainFailure with _$MainFailure {
  factory MainFailure.clientFailures({
    @Default("oops, Something went wrong,try again") String? error,
    @Default({}) Map messages,
    @Default(null) dynamic dump,
  }) = _clientFailures;

  factory MainFailure.serverFailures({
    @Default("oops, Something went wrong,try again") String? error,
    @Default({}) Map messages,
    @Default(null) dynamic dump,
  }) = _serverFailures;
}
