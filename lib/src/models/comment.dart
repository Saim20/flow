import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/models/member.dart';

class Comment {
  Member commenter;
  String comment;
  String taskId;
  String projectId;
  DateTime time;
  String? id;

  Comment({
    required this.commenter,
    required this.comment,
    required this.taskId,
    required this.projectId,
    required this.time,
    this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      'commenter': commenter.id,
      'comment': comment,
      'task_id': taskId,
      'project_id': projectId,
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
      taskId: map['task_id'],
      projectId: map['project_id'],
      id: map['id'],
      time: map['time'].toDate(),
    );
  }
}
