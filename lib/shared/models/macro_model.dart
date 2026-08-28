import 'package:freezed_annotation/freezed_annotation.dart';

part 'macro_model.freezed.dart';
part 'macro_model.g.dart';

@freezed
class MacroModel with _$MacroModel {
  const factory MacroModel({
    @Default(0) double protein,
    @Default(0) double carbs,
    @Default(0) double fat,
  }) = _MacroModel;

  factory MacroModel.fromJson(Map<String, dynamic> json) => _$MacroModelFromJson(json);
}

extension MacroModelExtension on MacroModel {
  double get calories => protein * 4 + carbs * 4 + fat * 9;
}
