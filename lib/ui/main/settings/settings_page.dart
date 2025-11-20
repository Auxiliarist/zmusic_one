import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  // Hardcoded data for demonstration
  static const List<Map<String, dynamic>> libraries = [
    {
      'id': 'default',
      'name': 'Default Library',
      'folders': ['/music/pop', '/music/rock']
    },
    {
      'id': 'lib1',
      'name': 'My Custom Library',
      'folders': ['/storage/emulated/0/Music']
    },
  ];

  final String selectedLibraryId = 'default';

  @override
  Widget build(BuildContext context) {
    // Find the selected library
    final selectedLibrary = libraries.firstWhere(
        (lib) => lib['id'] == selectedLibraryId,
        orElse: () => libraries[0]);

    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 16, right: 16, bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Library Section
            SectionHeader(title: "Music Library"),
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: selectedLibrary['id'],
                    isExpanded: true,
                    items: libraries
                        .map((lib) => DropdownMenuItem<String>(
                              value: lib['id'],
                              child: Text(lib['name']),
                            ))
                        .toList(),
                    onChanged: null, // no interaction
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => showCreateLibraryDialog(context), // no action
                  child: Text("Add New Library"),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton(
                  onPressed: null,
                  child: Text("Rescan"),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: null,
                  child: Text("Delete"),
                ),
              ],
            ),
            SizedBox(height: 16),
            // List of folder paths for selected library
            Text(
              "Folder Paths:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: selectedLibrary['folders'].length,
              itemBuilder: (context, index) {
                final folder = selectedLibrary['folders'][index];
                return ListTile(
                  title: Text(folder),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: null,
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: null,
                      ),
                    ],
                  ),
                );
              },
            ),
            ElevatedButton(
              onPressed: null,
              child: Text("Add Folder Path"),
            ),
            Divider(height: 40),
            // Placeholder for other sections
            SectionHeader(title: "Audio Effects"),
            // Add more settings here
          ],
        ),
      ),
    );
  }

  void showCreateLibraryDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      String libraryName = "";
      return AlertDialog(
        title: Text("New Library"),
        content: TextField(
          decoration: InputDecoration(labelText: "Library Name"),
          onChanged: (value) {
            libraryName = value;
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (libraryName.isNotEmpty) {
                // Save new library
                Navigator.pop(context);
              }
            },
            child: Text("Create"),
          ),
        ],
      );
    },
  );
}
}

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
