import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:firebase_core/firebase_core.dart';

import 'auth/firebase_auth/firebase_user_provider.dart';
import 'auth/firebase_auth/auth_util.dart';

import 'pages/landing_page_organization/landing_page_organization_widget.dart';
import 'pages/landing_page_volunteer/landing_page_volunteer_widget.dart';
import 'history_page/history_page_widget.dart';
import 'organization_profile/organization_profile_widget.dart';
import 'volunteer_profile/volunteer_profile_widget.dart';

import 'backend/firebase/firebase_config.dart';
import 'flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/flutter_flow_util.dart';

import 'package:floating_bottom_navigation_bar/floating_bottom_navigation_bar.dart';
import 'flutter_flow/nav/nav.dart';
import 'index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();

  await initFirebase();
  await FlutterFlowTheme.initialize();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = FlutterFlowTheme.themeMode;
  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;

  String getRoute([RouteMatch? routeMatch]) {
    final RouteMatch lastMatch =
        routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : _router.routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }

  List<String> getRouteStack() => _router.routerDelegate.currentConfiguration
      .matches
      .map((e) => getRoute(e))
      .toList();

  late Stream<BaseAuthUser> userStream;
  final authUserSub = authenticatedUserStream.listen((_) {});

  @override
  void initState() {
    super.initState();
    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);
    userStream = stepUpFirebaseUserStream()
      ..listen((u) => _appStateNotifier.update(u));
    jwtTokenStream.listen((_) {});
    Future.delayed(
      const Duration(milliseconds: 1000),
      () => _appStateNotifier.stopShowingSplashImage(),
    );
  }

  @override
  void dispose() {
    authUserSub.cancel();
    super.dispose();
  }

  void setThemeMode(ThemeMode mode) => setState(() {
        _themeMode = mode;
        FlutterFlowTheme.saveThemeMode(mode);
      });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'StepUp',
      routerConfig: _router,
      theme: ThemeData(brightness: Brightness.light, useMaterial3: false),
      darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: false),
      themeMode: _themeMode,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', '')],
    );
  }
}

class NavBarPage extends StatefulWidget {
  const NavBarPage({Key? key, this.initialPage, this.page}) : super(key: key);
  final String? initialPage;
  final Widget? page;
  @override
  _NavBarPageState createState() => _NavBarPageState();
}

class _NavBarPageState extends State<NavBarPage> {
  late String _currentPageName;
  Widget? _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPageName = widget.initialPage ?? 'Events';
    _currentPage = widget.page;
  }

  @override
Widget build(BuildContext context) {
  final isOrg = currentUserDocument?.userType == 'Organization';

  
  final tabs = isOrg
    ? {
        'Events': const OrganizationLandingPage(),
        'Profile': const OrganizationProfileWidget(),
      }
    : {
        'Events': const VolunteerLandingPage(),
        'History': const HistoryPageWidget(),
        'Profile': const VolunteerProfileWidget(),
      };

  
  final items = isOrg
    ? [
        FloatingNavbarItem(
          icon: Icons.event_note_outlined,
          title: 'Events',
        ),
        FloatingNavbarItem(
          icon: Icons.person_outline,
          title: 'Profile',
        ),
      ]
    : [
        FloatingNavbarItem(
          icon: Icons.event_note_outlined,
          title: 'Events',
        ),
        FloatingNavbarItem(
          icon: Icons.favorite_border,
          title: 'History',
        ),
        FloatingNavbarItem(
          icon: Icons.person_outline,
          title: 'Profile',
        ),
      ];

  
  final currentIndex = tabs.keys.toList().indexOf(_currentPageName);

  return Scaffold(
    body: _currentPage ?? tabs[_currentPageName]!,
    extendBody: true,
    bottomNavigationBar: FloatingNavbar(
      currentIndex: currentIndex,
      onTap: (i) => setState(() {
        _currentPage = null;
        _currentPageName = tabs.keys.toList()[i];
      }),
      items: items,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      selectedItemColor: FlutterFlowTheme.of(context).primary,
      unselectedItemColor: FlutterFlowTheme.of(context).secondaryText,
      selectedBackgroundColor:Colors.transparent,
      borderRadius: 8.0,
      itemBorderRadius: 8.0,
      margin: EdgeInsets.zero,
      padding: EdgeInsets.zero,
      width: double.infinity,
      elevation: 0.0,
    ),
  );
}
}