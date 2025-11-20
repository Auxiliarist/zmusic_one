import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:watch_it/watch_it.dart';
import 'package:zmusic_one/ui/router/app_router.dart';

class AlbumsTab extends StatelessWidget {
  const AlbumsTab({super.key});

  final List<String> albums = const [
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

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverGrid.builder(
          itemCount: albums.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 1,
            crossAxisSpacing: 1,
            mainAxisExtent: MediaQuery.heightOf(context) * 0.33,
          ),
          itemBuilder: (context, index) {
            final album = albums[index];
            return InkWell(
              onTap: () {
                print('album $album was clicked');
                di<AppRouter>().navigate(const NamedRoute('AlbumPage'));
                // context.router.root.push(const NamedRoute('AlbumPage'));
              },
              child: Stack(
                fit: StackFit.loose,
                children: [
                  Column(
                    children: [
                      Expanded(
                        flex: 3,
                        child: GridTile(
                          child: Hero(
                            tag: 'testtag$index', 
                            child: Image.asset(
                              'assets/images/intrinsic.jpg', 
                              fit: BoxFit.cover,
                            )
                          ),
                        ),
                      ),
                      Expanded(flex: 1, child: GridTileBar(title: Text("Name"), subtitle: Text("OK"), backgroundColor: Colors.amber,)),
                    ],
                  ),
                  
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

//Image.asset('assets/images/intrinsic.jpg',