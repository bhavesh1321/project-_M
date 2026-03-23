import 'package:freezed_annotation/freezed_annotation.dart';

part 'board_profile.freezed.dart';
part 'board_profile.g.dart';

@freezed
abstract class BoardProfile with _$BoardProfile {
  const factory BoardProfile({
    required String id,
    required String name,
    required String type,
    @Default([]) List<String> supportedFeatures,
    @Default({}) Map<String, int> pinMap,
    String? description,
    String? imageUrl,
  }) = _BoardProfile;

  factory BoardProfile.fromJson(Map<String, dynamic> json) =>
      _$BoardProfileFromJson(json);
}
