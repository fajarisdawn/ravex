// ignore_for_file: unnecessary_import, library_prefixes

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ravexchangeapp/domains/entities/Symbol.dart' as symbolEntity;
import 'package:ravexchangeapp/presentations/bloc/SymbolBloc.dart';
import 'package:ravexchangeapp/utils/constants/StorageName.dart';
import 'package:ravexchangeapp/utils/storage/Storage.dart';

class HomeView extends StatefulWidget {
  final VoidCallback onSymbolPicked;
  const HomeView({super.key, required this.onSymbolPicked});
  @override
  // ignore: library_private_types_in_public_api
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<symbolEntity.Symbol> _symbols = [];
  List<symbolEntity.Symbol> _searchResults = [];

  @override
  void initState() {
    _onLoadData();
    super.initState();
  }

  _onLoadData() async {
    final bloc = context.read<SymbolBloc>();
    bloc.add(FetchSymbolEvent());
  }

  void _filterResults(String query) async {
    setState(() {
      _searchResults = _symbols
          .where(
            (item) =>
                (item.symbol ?? '').toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  void _savedSymbol(String id) async {
    await Storage.setString(LOCALSTORAGENAME.savedSymbol.name, id);
    widget.onSymbolPicked();
  }

  Widget searchView(BuildContext context) {
    return SearchBar(
      padding: const WidgetStatePropertyAll<EdgeInsets>(
        EdgeInsets.symmetric(horizontal: 16.0),
      ),
      hintText: 'enter Symbol for search',
      onChanged: (value) {
        _filterResults(value);
      },
      leading: Icon(Icons.search_outlined),
    );
    // return SearchAnchor(
    //   builder: (BuildContext context, SearchController controller) {

    //   },
    //   suggestionsBuilder: (BuildContext context, SearchController controller) {
    //     return List<ListTile>.generate(_searchResults.length, (int index) {
    //       final symbolEntity.Symbol item = _searchResults[index];
    //       final String title = item.symbol ?? '';

    //       return ListTile(
    //         title: Text(title),
    //         onTap: () {
    //           _savedSymbol(item.id ?? '');
    //           setState(() {
    //             controller.closeView(title);
    //           });
    //         },
    //       );
    //     });
    //   },
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ravex")),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            searchView(context),
            SizedBox(height: 20),

            BlocBuilder(
              bloc: context.read<SymbolBloc>(),
              builder: (context, state) {
                switch (state) {
                  case SymbolLoading():
                    return SizedBox(
                      height: MediaQuery.sizeOf(context).height / 2,
                      child: Center(child: CircularProgressIndicator()),
                    );

                  case SymbolLoaded():
                    if (_symbols.isEmpty) {
                      _symbols = state.objects;
                      _searchResults = _symbols;
                    }

                    return Expanded(
                      child: ListView.builder(
                        itemCount: _searchResults.length,
                        itemBuilder: (context, index) {
                          final object = _symbols[index];
                          return ListTile(
                            title: Text(object.symbol?.toUpperCase() ?? "-"),
                            subtitle: Text(object.name ?? "-"),
                            leading: CachedNetworkImage(
                              imageUrl:
                                  _symbols[index].image ??
                                  "https://elouwerse.nl/placecircle/200",
                              progressIndicatorBuilder:
                                  (context, url, downloadProgress) =>
                                      CircularProgressIndicator(
                                        value: downloadProgress.progress,
                                        strokeWidth: 1,
                                      ),
                              errorWidget: (context, url, error) =>
                                  Icon(Icons.error),
                              width: 30,
                            ),
                            trailing: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "\$${object.currentPrice?.toString()}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // Icon(Icons.arrow_upward, size: 12),
                                Text(
                                  "${object.priceChangePercentage24H?.toString()}%",
                                  style: TextStyle(
                                    color:
                                        (object.priceChangePercentage24H
                                                ?.toString()
                                                .contains('-') ??
                                            false)
                                        ? Colors.redAccent
                                        : Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            onTap: () {
                              _savedSymbol(object.id ?? '');
                            },
                          );
                        },
                      ),
                    );
                  case SymbolError():
                    return Center(
                      child: Column(
                        spacing: 15,
                        children: [
                          Text(state.message),
                          Center(
                            child: ElevatedButton(
                              onPressed: _onLoadData,
                              child: Text("Reload"),
                            ),
                          ),
                        ],
                      ),
                    );

                  default:
                    return SizedBox(
                      height: MediaQuery.sizeOf(context).height / 2,
                      child: Center(child: CircularProgressIndicator()),
                    );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget quoteView(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
       
    ],);
  }
}
