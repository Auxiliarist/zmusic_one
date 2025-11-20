import 'package:auto_route/auto_route.dart';
import 'package:zmusic_one/ui/main/album_detail/album_page.dart';
import 'package:zmusic_one/ui/main/artist_detail/artist_page.dart';
import 'package:zmusic_one/ui/main/settings/settings_page.dart';

import '../main/library/albums/albums_tab.dart';
import '../main/library/artists/artists_tab.dart';
import '../main/library/playlists/playlists_tab.dart';
import '../main/library/songs/songs_tab.dart';
import '../main/library/tab_page.dart';
import '../main/main_page.dart';

/* Navigating to Named Routes
    You can either navigate to a named route by using the dynamic NamedRoute class to match by name 
    or by using the pushPath method to match by path.

    /// match by name
    router.push(NamedRoute('BookDetailsRoute', params: {'id': 1}));
    router.replace(NamedRoute('BookDetailsRoute', params: {'id': 1}));
    router.navigate(NamedRoute('BookDetailsRoute', params: {'id': 1}));

    /// match by path
    router.pushPath('/books/1');
    router.replacePath('/books/1');
    router.navigatePath('/books/1');
*/

/* Adding Named routes example

  NamedRouteDef(name: 'ex', builder: (context, data) => MainScreen(), initial: false),
  NamedRouteDef(name: 'ex', builder: (context, data) => SecondScreen(person: data.params.rawMap.values.first,)),

*/

class AppRouter extends RootStackRouter {

  //For working on one screen at a time

  // @override
  // List<AutoRoute> get routes => [NamedRouteDef(name: 'SettingsPage', builder: (context, data) => SettingsPage(), initial: true),];



  @override
  List<AutoRoute> get routes => [
    NamedRouteDef(name: 'MainPage', builder: (context, data) => MainPageShell(), initial: true, children: [
      NamedRouteDef(name: 'TabPage', builder: (context, data) => TabPage(), initial: true, children: [
        NamedRouteDef(name: 'SongsTab', builder:(context, data) => SongsTab(),),
        NamedRouteDef(name: 'AlbumsTab', builder:(context, data) => AlbumsTab(),),
        NamedRouteDef(name: 'ArtistsTab', builder:(context, data) => ArtistsTab(),),
        NamedRouteDef(name: 'PlaylistsTab', builder:(context, data) => PlaylistsTab(),),
      ]),
      NamedRouteDef(name: 'SettingsPage', builder: (context, data) => SettingsPage(),),
      CustomRoute(page: NamedRouteDef(name: 'AlbumPage', builder: (context, data) => AlbumPage(),).page, 
        transitionsBuilder: TransitionsBuilders.fadeIn,
        duration: Duration(milliseconds: 400),),
      CustomRoute(page: NamedRouteDef(name: 'ArtistPage', builder: (context, data) => ArtistPage(),).page, 
        transitionsBuilder: TransitionsBuilders.fadeIn,
        duration: Duration(milliseconds: 400),),
    ]),
  ];

  
}
