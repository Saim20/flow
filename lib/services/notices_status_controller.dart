import 'package:flow/models/notice.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final NoticeStatusController noticeStatusController = NoticeStatusController();

class NoticeStatusController with ChangeNotifier {
  Map<String, bool> starredNotices = {};
  Map<String, bool> readNotices = {};
  SharedPreferences? preferences;

  NoticeStatusController() {
    init();
  }

  void init() async {
    preferences = await SharedPreferences.getInstance();
    await getStarredNotices();
    await getReadNotices();
    notifyListeners();
  }

  getStarredNotices() async {
    final starredNotices = preferences!.getStringList('starredNotices');
    if (starredNotices != null) {
      for (var element in starredNotices) {
        this.starredNotices[element] = true;
      }
    }
    notifyListeners();
  }

  addStarredNotice(Notice notice) async {
    starredNotices[notice.id!] = true;
    await preferences!
        .setStringList('starredNotices', starredNotices.keys.toList());
    notifyListeners();
  }

  removeStarredNotice(Notice notice) async {
    starredNotices.remove(notice.id);
    await preferences!
        .setStringList('starredNotices', starredNotices.keys.toList());
    notifyListeners();
  }

  getReadNotices() async {
    final readNotices = preferences!.getStringList('readNotices');
    if (readNotices != null) {
      for (var element in readNotices) {
        this.readNotices[element] = true;
      }
    }
    notifyListeners();
  }

  readNotice(Notice notice) async {
    readNotices[notice.id!] = true;
    await preferences!.setStringList('readNotices', readNotices.keys.toList());
    notifyListeners();
  }

  markNoticeAsUnread(Notice notice) async {
    readNotices.remove(notice.id);
    await preferences!.setStringList('readNotices', readNotices.keys.toList());
    notifyListeners();
  }
}
