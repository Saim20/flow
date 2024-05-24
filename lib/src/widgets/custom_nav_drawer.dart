import 'package:flutter/material.dart';
import 'package:third_eye/src/theme.dart';
import '../pages/setter/home/data.dart';

class CustomNavDrawer extends StatefulWidget {
  const CustomNavDrawer({super.key});

  @override
  State<CustomNavDrawer> createState() => _CustomNavDrawerState();
}

class _CustomNavDrawerState extends State<CustomNavDrawer> {
  @override
  Widget build(BuildContext context) {
    List<ExpansionPanel> panels = pages.entries.map<ExpansionPanel>((entry) {
      final String groupName = entry.key;
      final Map<String, String> groupPages = entry.value;
      return ExpansionPanel(
        backgroundColor: Colors.transparent,
        canTapOnHeader: true,
        headerBuilder: (BuildContext context, bool state) {
          return ListTile(title: Text(groupName, style: const TextStyle(color: Colors.white),));
        },
        body: Column(
          children: groupPages.entries
              .map<Widget>((page) => ListTile(
                    title: Text(page.key),
                    onTap: () {
                      Navigator.pushNamed(context, page.value);
                    },
                  ))
              .toList(),
        ),
        isExpanded: false, // Start with all panels expanded
      );
    }).toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 320,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomLeft,
                colors: gradientColors),
          ),
          child: SingleChildScrollView(
            child: ExpansionPanelList(
              expandedHeaderPadding: const EdgeInsets.all(10),
              dividerColor: Colors.transparent,
              expandIconColor: Colors.black,
              expansionCallback: (int index, bool state) {
                setState(() {
                  List<ExpansionPanel> newPanels = List.from(panels);
                  newPanels[index] = ExpansionPanel(
                    headerBuilder: (context, isExpanded) => ListTile(
                      title: Text('Panel ${index + 1}'),
                    ),
                    body: ListTile(
                      title: Text('Content ${index + 1}'),
                    ),
                    isExpanded: !state,
                  );
                  panels = newPanels;
                });
              },
              children: panels,
            ),
          ),
        ),
      ],
    );
  }
}
