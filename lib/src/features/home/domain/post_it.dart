import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_it.freezed.dart';
part 'post_it.g.dart';

@freezed
class PostIt with _$PostIt {

  factory PostIt({
    @Default("") String id,
    required String text,
    required String author,
    required DateTime lastUpdate,
    required String parentId,
  }) = _PostIt;

  factory PostIt.fromJson(Map<String, dynamic> json) => _$PostItFromJson(json);
}