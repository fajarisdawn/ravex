import 'package:flutter/material.dart';
import 'package:ravexchangeapp/domains/usecases/TradeUseCase.dart';
import 'package:ravexchangeapp/domains/usecases/CurrencyUsecase.dart';
import 'package:ravexchangeapp/domains/usecases/SymbolUsecase.dart';
import 'package:ravexchangeapp/main.dart';
import 'package:ravexchangeapp/presentations/bloc/CurrencyBloc.dart';
import 'package:ravexchangeapp/presentations/bloc/SymbolBloc.dart';
import 'package:ravexchangeapp/presentations/bloc/TradeBloc.dart';
import 'package:ravexchangeapp/presentations/views/home/home_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ravexchangeapp/presentations/views/profiles/profile_view.dart';
import 'package:ravexchangeapp/presentations/views/trade/trade_view.dart';
import 'package:ravexchangeapp/utils/constants/StorageName.dart';
import 'package:ravexchangeapp/utils/storage/Storage.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  // ignore: library_private_types_in_public_api
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  int selectedIndex = 0;
  final PageController _pageController = PageController();
  List<Widget> pages = <Widget>[];

  void onTabTapped(int index) {
    setState(() {
      selectedIndex = index;
      _pageController.jumpToPage(index);
    });
  }

  @override
  void initState() {
    _populateLocalValue();
    super.initState();
  }

  _populateLocalValue() async {
    final symbol = await Storage.getString(LOCALSTORAGENAME.savedSymbol.name);
    final balance = await Storage.getString(LOCALSTORAGENAME.savedBalance.name);
    final currency = await Storage.getString(
      LOCALSTORAGENAME.savedCurrency.name,
    );
    final timeframe = await Storage.getString(
      LOCALSTORAGENAME.savedTimeframe.name,
    );

    if (symbol.isEmpty) {
      await Storage.setString(LOCALSTORAGENAME.savedSymbol.name, 'bitcoin');
    }

    if (timeframe.isEmpty) {
      await Storage.setString(LOCALSTORAGENAME.savedTimeframe.name, '1');
    }

    if (currency.isEmpty) {
      await Storage.setString(LOCALSTORAGENAME.savedTimeframe.name, 'usd');
    }

    if (balance.isEmpty) {
      await Storage.setString(LOCALSTORAGENAME.savedBalance.name, '1000');
    }

    pages = <Widget>[
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => SymbolBloc(getIt<SymbolsUseCase>())),
          BlocProvider(
            create: (_) => CurrencyBloc(getIt<GetCurrenciesUseCase>()),
          ),
        ],
        child: HomeView(
          onSymbolPicked: () {
            onTabTapped(1);
          },
        ),
      ),

      // HomeView(
      //   onSymbolPicked: () {
      //     onTabTapped(1);
      //   },
      // ),

      // TradeView(),

      // ProfileView(),
      BlocProvider(
        create: (_) =>
            TradeBloc(getIt<TradeUseCase>(), getIt<SymbolsUseCase>()),
        child: TradeView(),
      ),

      BlocProvider(
        create: (_) => CurrencyBloc(getIt<GetCurrenciesUseCase>()),
        child: ProfileView(),
      ),
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey[900]!,
          brightness: Brightness.dark,
        ),
        // ···
        brightness: Brightness.dark,
        useMaterial3: true,
        // Define the default `TextTheme`. Use this to specify the default
        // text styling for headlines, titles, bodies of text, and more.
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 72, fontWeight: FontWeight.bold),
          // ···
        ),
      ),
      home: Scaffold(
        body: Center(
          child: PageView(
            controller: _pageController,
            children: pages,
            onPageChanged: (value) {
              onTabTapped(value);
            },
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.grey[900],
          currentIndex: selectedIndex,
          selectedItemColor: Colors.amberAccent,
          unselectedItemColor: Colors.grey[700],
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          showSelectedLabels: false,
          showUnselectedLabels: false,
          onTap: onTabTapped,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_customize_outlined),
              label: 'Home',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.candlestick_chart_outlined),
              label: 'Market',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
