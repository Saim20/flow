import 'package:flow/services/data_controller.dart';
import 'package:flow/models/member.dart';

class Comment {
  Member commenter;
  String comment;
  bool starred;
  DateTime time;
  String? taskId;
  String? clientId;

  Comment({
    required this.commenter,
    required this.comment,
    required this.time,
    this.starred = false,
    this.taskId,
    this.clientId,
  });

  Map<String, dynamic> toMap() {
    return {
      'commenter': commenter.id,
      'comment': comment,
      'taskId': taskId,
      'time': time,
      'starred': starred,
      'clientId': clientId,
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
      clientId: map['clientId'],
    );
  }
}
