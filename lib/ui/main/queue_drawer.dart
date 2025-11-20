import 'dart:ui';

import 'package:flutter/material.dart';

class QueueDrawer extends StatelessWidget {
   QueueDrawer({super.key});

  final List<String> queue = [
    "Song 1",
    "Song 2",
    "Song 3",
    "Song 4",
    "Song 5",
    "Song 6",
    "Song 7",
    "Song 8",
    "Song 9",
    "Song 10",
    "Song 11",
    "Song 12",
    "Song 13",
  ];
  // Track the color and icon to show in the background
  //Color _backgroundColor = Colors.grey[300]!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Add Queue info (Songs, Duration)
          Expanded(flex: 1, child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Ask to delete queue first
                IconButton(onPressed: () {
                  queue.removeRange(0, queue.length);
                }, icon: Icon(Icons.playlist_remove)),
                Text("Queue"),
                IconButton(onPressed: () {}, icon: Icon(Icons.playlist_add)),
              ],
            ),
          )),
          Expanded(flex: 10, child: Padding(
            padding: EdgeInsets.only(bottom: (MediaQuery.heightOf(context) * 0.1)),
            child: CustomScrollView(
              slivers: [
                SliverReorderableList(itemBuilder:(context, index) {
                  final song = queue[index];

                  return Dismissible(
                    key: Key('$index'),
                    direction: DismissDirection.horizontal,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(right: 16.0),
                      child: const Icon(
                        Icons.delete_rounded,
                        color: Colors.white,
                      ),
                    ),
                    secondaryBackground: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 16.0),
                      child: const Icon(
                        Icons.delete_rounded,
                        color: Colors.white,
                      ),
                    ),
                    onDismissed: (direction) {
                      // Handle dismiss
                    },
                    // Use the onUpdate callback to change the state based on drag progress
                    onUpdate: (details) {
                      // Get the displacement, or how much the item has moved horizontally
                      /*
                        final displacement = details.progress;
                        if (displacement > 0.5) { // Left-to-right swipe
                          _backgroundColor = Colors.green;
                          _backgroundIcon = Icons.check;
                        } else if (displacement < -0.5) { // Right-to-left swipe
                          _backgroundColor = Colors.red;
                          _backgroundIcon = Icons.delete;
                        } else { // Return to neutral color if not past threshold
                          _backgroundColor = Colors.grey[300]!;
                          _backgroundIcon = Icons.drag_handle;
                        }
                      */
                    },
                    child: ListTile(                 
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey[700],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Image.asset(
                              'assets/images/intrinsic.jpg', 
                              fit: BoxFit.cover,
                            ),
                      ),
                      title: Text(song),
                      subtitle: Text(song),
                      trailing: ReorderableDragStartListener(index: index, child: Icon(Icons.drag_handle_rounded)),
                      onTap: () {
                        
                      },
                    ),
                  );
                }, itemCount: queue.length, onReorder:(oldIndex, newIndex) {
                  if (oldIndex < newIndex) {
                    newIndex -= 1;
                  }
                  final String item = queue.removeAt(oldIndex);
                  queue.insert(newIndex, item);
                }, proxyDecorator: (child, index, animation) {
                  return AnimatedBuilder(
                    animation: animation,
                    builder: (BuildContext context, Widget? child) {
                      final double animValue = Curves.easeInOut.transform(animation.value);
                      final double elevation = lerpDouble(0, 6, animValue)!;
                      return Material(
                        elevation: elevation,
                        color: Colors.amber,
                        shadowColor: Colors.black,
                        child: child,
                      );
                    },
                    child: child,
                  );
                },),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
