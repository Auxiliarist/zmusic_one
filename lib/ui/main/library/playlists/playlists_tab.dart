import 'package:flutter/material.dart';

class PlaylistsTab extends StatelessWidget {
  const PlaylistsTab({super.key});

  final List<String> playlists = const [
    "Song 1",
    "Song 2",
    "Song 3",

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      persistentFooterDecoration: BoxDecoration(color: Colors.transparent),
      persistentFooterAlignment: AlignmentDirectional.center,
      persistentFooterButtons: [TextButton(onPressed:() {
        showCreatePlaylistDialog(context);
      }, child: Text("Create new playlist"))],
      body: ListView.builder(
          itemCount: playlists.length,
          physics: ScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            final playlist = playlists[index];
            return ListTile(
              leading: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(Icons.music_note, color: Colors.white54),
                ),
              title: Text(playlist),
              subtitle: Text(playlist),
              trailing: PopupMenuButton<int>(
                icon: Icon(Icons.more_vert, color: Colors.white),
                onSelected: (value) {
                  // Handle menu selection
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 0,
                    child: Text('Add to Playlist'),
                  ),
                  PopupMenuItem(
                    value: 1,
                    child: Text('Delete'),
                  ),
                ],
              ),
              onTap: () {
                // Your click event code
                print('Clicked on $playlist');
                // e.g., navigate to a detail page or show options
                // controller.open();
              },
            );
          },
        ),
    );
  }

  Future<String?> showCreatePlaylistDialog(BuildContext context) {
  String playlistName = '';

  return showDialog<String>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Create New Playlist'),
        content: TextField(
          autofocus: true,
          decoration: InputDecoration(
            labelText: 'Playlist Name',
            hintText: 'Enter playlist name',
          ),
          onChanged: (value) {
            playlistName = value;
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(null),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (playlistName.trim().isEmpty) return;
              Navigator.of(context).pop(playlistName.trim());
            },
            child: Text('Create'),
          ),
        ],
      );
    },
  );
}
}