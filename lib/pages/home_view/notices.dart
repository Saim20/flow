import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/pages/add_notice_view.dart';
import 'package:flow/pages/notice_details_view.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/data/notices_status_controller.dart';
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
                  final news = snapshot.data;
                  if (news == null || news.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('No news available'),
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
                  return NewsList(
                    news: news,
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

class NewsTile extends StatefulWidget {
  const NewsTile({
    super.key,
    required this.news,
    required this.onStarred,
  });

  final Notice news;
  final Function onStarred;

  @override
  State<NewsTile> createState() => _NewsTileState();
}

class _NewsTileState extends State<NewsTile> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: localDataController,
        builder: (context, child) {
          bool starred =
              localDataController.starredNotices.containsKey(widget.news.id);
          bool isRead =
              localDataController.readNotices.containsKey(widget.news.id);
          return ListTile(
            onTap: () {
              localDataController.readNotice(widget.news);
              context.push(NoticeDetailsView.routeName, extra: widget.news);
            },
            title: Text(
              widget.news.title,
              maxLines: 1,
              style: TextStyle(
                color: blue5,
                fontWeight: isRead ? null : FontWeight.bold,
              ),
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.news.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    // style: const TextStyle(color: Colors.grey),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  dateTimeToDDMMMMYYYY(widget.news.publishedAt),
                  style: const TextStyle(color: Colors.grey),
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
                  await localDataController.removeStarredNotice(widget.news);
                } else {
                  await localDataController.addStarredNotice(widget.news);
                }
                await dataController.updateNotice(widget.news);
                setState(() {
                  widget.onStarred();
                });
              },
            ),
          );
        });
  }
}

class NewsList extends StatefulWidget {
  const NewsList({
    super.key,
    required this.news,
    required this.onRefresh,
  });

  final List<Notice> news;
  final Function onRefresh;

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  int selection = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: localDataController,
        builder: (context, child) {
          List<Notice> news = widget.news;
          if (selection == 1) {
            news = news.where((element) {
              return !localDataController.readNotices.containsKey(element.id);
            }).toList();
          } else if (selection == 2) {
            news = news.where((element) {
              return localDataController.starredNotices.containsKey(element.id);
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
                  return NewsTile(
                    news: news[index],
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
