import 'package:third_eye/src/controllers/data_controller.dart';
import 'package:third_eye/src/models/member.dart';

class Comment {
  Member commenter;
  String taskId;
  String comment;
  bool starred;
  DateTime time;

  Comment({
    required this.commenter,
    required this.comment,
    required this.time,
    required this.taskId,
    this.starred = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'commenter': commenter.id,
      'comment': comment,
      'taskId': taskId,
      'time': time,
      'starred': starred,
    };
  }

  factory Comment.fromMap(
      Map<String, dynamic> map, DataController dataController) {
    final commenter = dataController.getMember(map['commenter']);
    if (commenter == null) {
      throw Exception('Commenter not found');
    }
    return Comment(
      commenter: commenter,
      comment: map['comment'],
      time: map['time'].toDate(),
      taskId: map['taskId'],
      starred: map['starred'],
    );
  }
}
