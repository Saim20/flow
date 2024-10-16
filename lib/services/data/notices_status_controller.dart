import 'package:flow/models/notice.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final NoticeStatusController localDataController = NoticeStatusController();

class NoticeStatusController with ChangeNotifier {
  Map<String, Notice> starredNotices = {};
  Map<String, Notice> readNotices = {};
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
        Notice notice = Notice.fromJson(element);
        this.starredNotices[notice.id!] = notice;
      }
    }
    notifyListeners();
  }

  addStarredNotice(Notice notice) async {
    starredNotices[notice.id!] = notice;
    await preferences!.setStringList('starredNotices',
        starredNotices.values.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  removeStarredNotice(Notice notice) async {
    starredNotices.remove(notice.id);
    await preferences!.setStringList('starredNotices',
        starredNotices.values.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  getReadNotices() async {
    final readNotices = preferences!.getStringList('readNotices');
    if (readNotices != null) {
      for (var element in readNotices) {
        Notice notice = Notice.fromJson(element);
        this.readNotices[notice.id!] = notice;
      }
    }
    notifyListeners();
  }

  readNotice(Notice notice) async {
    readNotices[notice.id!] = notice;
    await preferences!.setStringList(
        'readNotices', readNotices.values.map((e) => e.toJson()).toList());
    notifyListeners();
  }

  markNoticeAsUnread(Notice notice) async {
    readNotices.remove(notice.id);
    await preferences!.setStringList(
        'readNotices', readNotices.values.map((e) => e.toJson()).toList());
    notifyListeners();
  }
}
