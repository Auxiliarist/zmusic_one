import 'package:flutter/material.dart';

class SongsTab extends StatelessWidget {
  const SongsTab({super.key});

  final List<String> songs = const [
    "Song 1",
    "Song 2",
    "Song 3",
    "Song 4",
    "Song 5",
    "Song 6",
    "Song 7", "Song 8","Song 9","Song 10","Song 11","Song 12","Song 13",
  ];

  @override
  Widget build(BuildContext context) {
    return 
        ListView.builder(
          itemCount: songs.length,
          physics: ScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            final song = songs[index];
            return ListTile(
              leading: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                              'assets/images/intrinsic.jpg', 
                              fit: BoxFit.cover,
                            ),
                ),
              title: Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(song),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(song),
              ),
              trailing: PopupMenuButton<int>(
                icon: Icon(Icons.more_vert, color: Colors.white),
                onSelected: (value) {
                  // Handle menu selection
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 0,
                    child: Text('Play next'),
                  ),
                  PopupMenuItem(
                    value: 1,
                    child: Text('Add to queue'),
                  ),
                  PopupMenuItem(
                    value: 2,
                    child: Text('Add to Playlist'),
                  ),
                  PopupMenuItem(
                    value: 3,
                    child: Text('Delete'),
                  ),
                ],
              ),
              onTap: () {
                // Your click event code
                print('Clicked on $song');
                // e.g., navigate to a detail page or show options
                // controller.open();
              },
            );
          },
        );
      
    
  }
}