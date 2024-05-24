import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/widgets/logo.dart';
import 'package:third_eye/src/widgets/responsive_card.dart';

class AccountEntryView extends StatefulWidget {
  const AccountEntryView(
      {super.key, required this.data, required this.dataController});
  final Map<String, String> data;
  final DataController dataController;

  static const String routeName = '/entry/sales';

  @override
  State<AccountEntryView> createState() => _AccountEntryViewState();
}

class _AccountEntryViewState extends State<AccountEntryView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.data['title']!),
      ),
      body: Center(
          child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: ResponsiveCard(
          child: Column(
            children: [
              const Logo(),
              const SizedBox(height: 20),
              TextFormField(
                  decoration: const InputDecoration(
                hintText: 'Amount',
              )),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () {}, child: const Text('Submit')),
            ],
          ),
        ),
      )),
    );
  }
}
