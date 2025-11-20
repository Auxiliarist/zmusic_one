import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sliding_up_panel_custom/sliding_up_panel_custom.dart';
import 'package:zmusic_one/ui/main/now_playing/now_playing_page.dart';
import 'package:zmusic_one/ui/main/now_playing/np_collapsed.dart';

class MainPageShell extends StatelessWidget {
  const MainPageShell({super.key});
  //TODO: Create Local pos variable and set it equal to position from onPanelSlide,
  // then pass it to other view in constructor xDDDDDD
  @override
  Widget build(BuildContext context) {
    return SlidingUpPanel(
        options: SlidingUpPanelOptions(
          initialMinHeight: MediaQuery.heightOf(context) * 0.1,
          initialMaxHeight: MediaQuery.heightOf(context),
          parallaxEnabled: true,
          backdropEnabled: true,
        ),
        collapsed: NpCollapsed(),
        panel: NowPlayingPage(),
        body: AutoRouter(),
    );
  }
}

//navigatorObservers: () => [HeroController()]