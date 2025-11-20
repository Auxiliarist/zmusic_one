import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:watch_it/watch_it.dart';

class NpCollapsed extends StatelessWidget with WatchItMixin {
  const NpCollapsed({super.key});
  @override
  Widget build(BuildContext context) {
    enableTracing();
    // Hardcoded data
    final String songTitle = "Song Title";
    final String artistName = "Artist Name";

    return Material(
      child: ListTile(
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        mouseCursor: SystemMouseCursors.basic,
        contentPadding: EdgeInsets.only(bottom: 10, left: 10, right: 10),
        leading: Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.grey[700],
              borderRadius: BorderRadius.circular(4),
            ),
            child: Image.asset(
                              'assets/images/intrinsic.jpg', 
                              fit: BoxFit.cover,
                            ),
          ),
        ),
        // Custom title widget with stacked song title and artist+duration
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              songTitle,
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            // SizedBox(height: 4),
            Text(
              artistName,
              style: TextStyle(color: Colors.grey[400], fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(CupertinoIcons.play_arrow_solid),
          color: Colors.white,
          iconSize: 24,
          onPressed: () {},
        ),
        onTap: () {
          // Your click event code
          print('Clicked on $songTitle}');
          // e.g., navigate to a detail page or show options
          //controller.open();
        },
      ),
    );
  }
}


/*
import 'package:flutter/material.dart';

class NpCollapsed extends StatelessWidget {
  const NpCollapsed({super.key});
  @override
  Widget build(BuildContext context) {
    // Hardcoded data
    final String songTitle = "Song Title";
    final String artistName = "Artist Name";
    final String albumName = "Album Name";
    final String releaseYear = "2023";
    final String elapsedTime = "1:23";
    final String totalDuration = "3:45";

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.grey[300], // Solid color placeholder
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(Icons.music_note, color: Colors.white54),
        ),
        const SizedBox(width: 8,),
        Column(
          //crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              songTitle, 
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500
              ),
            ),
            Text(
              artistName, 
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black54
              ),
            ),
          ],
        ),
        IconButton(onPressed:() {
          
        }, icon: Icon(Icons.play_arrow))
      ]
    );
  }
}
*/