import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/greetings_panel.dart';
import '../pages/setter/home/data.dart';

class CustomNavDrawer extends StatefulWidget {
  const CustomNavDrawer({super.key, required this.authController});
  final AuthController authController;
 

  @override
  State<CustomNavDrawer> createState() => _CustomNavDrawerState();
}

class _CustomNavDrawerState extends State<CustomNavDrawer> {
  final List<PageGroup> pageGroups = generatePageGroups();
  

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomLeft,
            colors: gradientColors),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GreetingsPanel(authController: widget.authController),
          
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: ExpansionPanelList(
                expandIconColor: Colors.yellow,
                dividerColor: Colors.transparent,
                expansionCallback: (int index, bool state) {
                  setState(() {
                    pageGroups[index].isExpanded = state;
                  });
                },
                children: pageGroups.map((e) {
                  return ExpansionPanel(
                      backgroundColor: Colors.transparent,                      
                      canTapOnHeader: true,
                      isExpanded: e.isExpanded,
                      headerBuilder: (context, bool state) {
                        return ListTile(
                            title: Text(
                          e.groupName,
                          style: e.isExpanded ? TextStyle(color: buttonColor) : const TextStyle(color: Colors.white),
                        ));
                      },
                      body: Column(
                        children: e.pages.entries
                            .map(
                              (page) => ListTile(
                                title: Text(page.key,
                                    style: const TextStyle(
                                      color: Colors.white,
                                    )),
                                onTap: () {
                                  Navigator.pushReplacementNamed(
                                      context, page.value);
                                },
                              ),
                            )
                            .toList(),
                      ));
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
