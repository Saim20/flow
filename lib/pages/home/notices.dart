import 'package:flow/helpers/colors.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/pages/add_notice_view.dart';
import 'package:flow/pages/notice_details_view.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/notices_status_controller.dart';
import 'package:flutter/material.dart';
import 'package:flow/constants/theme.dart';
import 'package:go_router/go_router.dart';

class NoticesSection extends StatefulWidget {
  const NoticesSection({
    super.key,
  });

  @override
  State<NoticesSection> createState() => _NoticesSectionState();
}

class _NoticesSectionState extends State<NoticesSection> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: FutureBuilder(
              future: dataController.getNotices(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  final notices = snapshot.data;
                  if (notices == null || notices.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('No notice available'),
                            const SizedBox(width: 10),
                            IconButton(
                              onPressed: () {
                                setState(() {});
                              },
                              icon: const Icon(Icons.refresh),
                            ),
                          ],
                        )),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            context.push(AddNoticeView.routeName);
                          },
                          child: const Text('Add Notice'),
                        ),
                      ],
                    );
                  }
                  return NoticeList(
                    notices: notices,
                    onRefresh: () {
                      setState(() {});
                    },
                  );
                }
              }),
        ),
      ),
    );
  }
}

class NoticeTile extends StatefulWidget {
  const NoticeTile({
    super.key,
    required this.notices,
    required this.onStarred,
  });

  final Notice notices;
  final Function onStarred;

  @override
  State<NoticeTile> createState() => _NoticeTileState();
}

class _NoticeTileState extends State<NoticeTile> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: noticeStatusController,
        builder: (context, child) {
          bool starred = noticeStatusController.starredNotices
              .containsKey(widget.notices.id);
          bool isRead =
              noticeStatusController.readNotices.containsKey(widget.notices.id);
          return ListTile(
            onTap: () {
              noticeStatusController.readNotice(widget.notices);
              context.push(NoticeDetailsView.routeName, extra: widget.notices);
            },
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      if (!isRead)
                        Container(
                          height: 10,
                          width: 10,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      if (!isRead)
                        const SizedBox(
                          width: 10,
                        ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        widget.notices.title,
                        maxLines: 1,
                        style: TextStyle(
                          color: blue5,
                          fontWeight: isRead ? null : FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  dateTimeToDDMMMMYYYY(widget.notices.publishedAt),
                  style: TextStyle(
                    color: getNoticePriorityColor(widget.notices.priority),
                  ),
                ),
              ],
            ),
            trailing: IconButton(
              icon: starred
                  ? const Icon(
                      Icons.star,
                      color: buttonColor,
                    )
                  : const Icon(Icons.star_border),
              onPressed: () async {
                if (starred) {
                  await noticeStatusController
                      .removeStarredNotice(widget.notices);
                } else {
                  await noticeStatusController.addStarredNotice(widget.notices);
                }
                await dataController.updateNotice(widget.notices);
                setState(() {
                  widget.onStarred();
                });
              },
            ),
          );
        });
  }
}

class NoticeList extends StatefulWidget {
  const NoticeList({
    super.key,
    required this.notices,
    required this.onRefresh,
  });

  final List<Notice> notices;
  final Function onRefresh;

  @override
  State<NoticeList> createState() => _NoticeListState();
}

class _NoticeListState extends State<NoticeList> {
  int selection = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: noticeStatusController,
        builder: (context, child) {
          List<Notice> news = widget.notices;
          if (selection == 1) {
            news = news.where((element) {
              return !noticeStatusController.readNotices
                  .containsKey(element.id);
            }).toList();
          } else if (selection == 2) {
            news = news.where((element) {
              return noticeStatusController.starredNotices
                  .containsKey(element.id);
            }).toList();
          }
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 320,
                        child: SegmentedButton(
                            style: ButtonStyle(
                              textStyle:
                                  WidgetStateProperty.resolveWith<TextStyle>(
                                (Set<WidgetState> states) {
                                  if (states.contains(WidgetState.selected)) {
                                    return const TextStyle();
                                  }
                                  return const TextStyle();
                                },
                              ),
                              backgroundColor: const WidgetStatePropertyAll(
                                  Colors.transparent),
                            ),
                            selected: {selection},
                            onSelectionChanged: (set) {
                              setState(() {
                                selection = set.first;
                              });
                            },
                            segments: const [
                              ButtonSegment(
                                value: 0,
                                label: Text('All'),
                              ),
                              ButtonSegment(
                                value: 1,
                                label: Text('Unread'),
                              ),
                              ButtonSegment(
                                value: 2,
                                label: Text('Marked'),
                              ),
                            ]),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () {
                          widget.onRefresh();
                        },
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.push(AddNoticeView.routeName);
                    },
                    child: const Text('Add Notice'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ListView.builder(
                shrinkWrap: true,
                itemCount: news.length,
                itemBuilder: (context, index) {
                  return NoticeTile(
                    notices: news[index],
                    onStarred: () {
                      setState(() {});
                    },
                  );
                },
              ),
            ],
          );
        });
  }
}
