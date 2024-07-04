import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/models/member.dart';

class Comment {
  Member commenter;
  String comment;
  DateTime time;

  Comment({
    required this.commenter,
    required this.comment,
    required this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      'commenter': commenter.id,
      'comment': comment,
      'time': time,
    };
  }

  factory Comment.fromMap(Map<String, dynamic> map,DataController dataController) {
    final commenter = dataController.getMember(map['commenter']);
    if (commenter == null) {
      throw Exception('Commenter not found');
    }
    return Comment(
      commenter: commenter,
      comment: map['comment'],
      time: map['time'].toDate(),
    );
  }
}
