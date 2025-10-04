import 'package:freezed_annotation/freezed_annotation.dart';

part 'salesman_model.freezed.dart';
part 'salesman_model.g.dart';

@freezed
class Salesman with _$Salesman {
  const factory Salesman({
    @JsonKey(name: 'SECODE') required String id,
    @JsonKey(name: 'SENAME') required String name,
  }) = _Salesman;

  factory Salesman.fromJson(Map<String, dynamic> json) =>
      _$SalesmanFromJson(json);
}
