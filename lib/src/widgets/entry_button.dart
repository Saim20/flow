import 'package:flutter/material.dart';
import 'package:third_eye/src/pages/setter/home/destinations/entries/account_entry_view.dart';

class EntryButton extends StatelessWidget {
  const EntryButton({
    super.key,
    required this.title
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 0xe3, 0xf3, 0xff),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),        
      ),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        //text on the left side
        child: Row(
          children: [
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(fontSize: 16)
            ),
          ],
          
        )
        
      ),
          onPressed: () {
            Navigator.pushNamed(context, AccountEntryView.routeName, arguments: {
              'Title': title,
              'data': '325000'
            } );
          },
        );
  }
}
