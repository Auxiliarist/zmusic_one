import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:watch_it/watch_it.dart';
import 'package:zmusic_one/ui/main/queue_drawer.dart';

import '../../router/app_router.dart';

class TabPage extends StatelessWidget with WatchItMixin {
  const TabPage({super.key});
  @override
  Widget build(BuildContext context) {
    enableTracing(logRebuilds: true, logHandlers: true);
    return AutoTabsRouter.tabBar(   
      routes: [
        NamedRoute('SongsTab'),
        NamedRoute('AlbumsTab'),
        NamedRoute('ArtistsTab'),
        NamedRoute('PlaylistsTab'),
      ],
      builder: (context, child, tabController) {
        return Scaffold(
          appBar: AppBar(
            title: Text('zmusic'),
            bottom: TabBar(
              controller: tabController,
              isScrollable: true,
              tabs: const [
                Tab(text: 'Songs', icon: Icon(Icons.my_library_music)),
                Tab(text: 'Albums', icon: Icon(Icons.album)),
                Tab(text: 'Artists', icon: Icon(Icons.art_track)),
                Tab(text: 'Playlists', icon: Icon(Icons.playlist_add)),
              ]),
            actions: [
              IconButton(
                icon: const Icon(Icons.search_rounded),
                tooltip: 'Search',
                onPressed: () {
                  // handle the press
                },
              ),
              IconButton(
                icon: const Icon(Icons.settings_rounded),
                tooltip: 'Open settings',
                onPressed: () {
                  // handle the press
                  di<AppRouter>().navigate(const NamedRoute('SettingsPage'));
                },
              ),
            ],
          ),
          drawer: Drawer(
            elevation: 2,
            //width: MediaQuery.widthOf(context) * 0.8,
            child: QueueDrawer(),
          ),
          body: Padding(
            //Add check for slideuppanel open or not
            padding: EdgeInsets.only(bottom: MediaQuery.heightOf(context) * 0.1),
            child: child,
          ),
        );
      },
    );
  }
}

//navigatorObservers: () => [HeroController()],