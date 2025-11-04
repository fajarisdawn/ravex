// ignore_for_file: library_prefixes

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ravexchangeapp/domains/entities/CandleOHLC.dart';
import 'package:ravexchangeapp/domains/entities/Coin.dart';
import 'package:ravexchangeapp/domains/entities/Symbol.dart' as entity;
import 'package:ravexchangeapp/presentations/bloc/TradeBloc.dart';
import 'package:ravexchangeapp/utils/constants/StorageName.dart';
import 'package:ravexchangeapp/utils/storage/Storage.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TradeView extends StatefulWidget {
  const TradeView({super.key});

  @override
  TradeViewState createState() => TradeViewState();
}

class TradeViewState extends State<TradeView> {
  entity.Symbol? object;

  late TrackballBehavior _trackballBehavior;
  // late ZoomPanBehavior _zoomPanBehavior;
  late CrosshairBehavior _crosshairBehavior;

  String? selectedSymbol;
  String? selectedTimeframe;
  num? openPrice;
  num? highPrice;
  num? lowPrice;
  num? closePrice;

  List<String> timeframes = ['1D', '1W', '2W', '1M', '3M', '6M', '1Y'];

  @override
  void initState() {
    super.initState();

    _onLoadOHLCData();

    _trackballBehavior = TrackballBehavior(
      enable: true,
      tooltipDisplayMode: TrackballDisplayMode.none,
      activationMode: ActivationMode.singleTap,
      shouldAlwaysShow: true,
    );

    // _zoomPanBehavior = ZoomPanBehavior(
    //   enablePinching: true,
    //   enableDoubleTapZooming: false,
    //   enableSelectionZooming: false,
    //   zoomMode: ZoomMode.xy,
    //   enableDirectionalZooming: true,
    //   enableMouseWheelZooming: true,
    //   enablePanning: true,
    // );

    _crosshairBehavior = CrosshairBehavior(
      activationMode: ActivationMode.longPress,
      enable: true,
      hideDelay: 0,
      shouldAlwaysShow: true,
    );
  }

  _onLoadOHLCData() async {
    selectedSymbol = await Storage.getString(LOCALSTORAGENAME.savedSymbol.name);

    final timeframe = await Storage.getString(
      LOCALSTORAGENAME.savedTimeframe.name,
    );

    setState(() {
      switch (timeframe) {
        case "1":
          selectedTimeframe = '1D';
          break;
        case "7":
          selectedTimeframe = '1W';
          break;
        case "14":
          selectedTimeframe = '2W';
          break;
        case "30":
          selectedTimeframe = '1M';
          break;
        case "90":
          selectedTimeframe = '3M';
          break;
        case "180":
          selectedTimeframe = '6M';
          break;
        case "365":
          selectedTimeframe = '1Y';
          break;
      }

      final bloc = context.read<TradeBloc>();
      bloc.add(FetchTradeEvent());
    });
  }

  _setTimeframe(String value) async {
    setState(() {
      selectedTimeframe = value;
      String timeframe = '';
      switch (value) {
        case "1D":
          timeframe = '1';
          break;
        case "1W":
          timeframe = '7';
          break;
        case "2W":
          timeframe = '14';
          break;
        case "1M":
          timeframe = '30';
          break;
        case "3M":
          timeframe = '90';
          break;
        case "6M":
          timeframe = '180';
          break;
        case "1Y":
          timeframe = '365';
          break;
      }
      Storage.setString(LOCALSTORAGENAME.savedTimeframe.name, timeframe);
    });

    await _onLoadOHLCData();
  }

  _setSymbol(String id) async {
    setState(() {
      Storage.setString(LOCALSTORAGENAME.savedSymbol.name, id);
    });

    await _onLoadOHLCData();
  }

  void showBottomSheet(BuildContext context, List<Coin> items) {
    Scaffold.of(context).showBottomSheet((BuildContext context) {
      return Container(
        // height: 200,
        color: Colors.grey[900],
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Column(
                children: items
                    .map(
                      (item) => ListTile(
                        title: Text(item.symbol.toUpperCase()),
                        onTap: () {
                          selectedSymbol = item.symbol;
                          _setSymbol(item.id);
                          Navigator.pop(context);
                        },
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Trade")),
      body: Center(
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                BlocBuilder(
                  bloc: context.read<TradeBloc>(),
                  builder: (context, state) {
                    switch (state) {
                      case TradeInitial():
                        return SizedBox(
                          height: MediaQuery.sizeOf(context).height / 2,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      case TradeLoaded():
                        final objects = state.objects;
                        final coins = state.coins;
                        return Stack(
                          children: <Widget>[
                            SizedBox(
                              height: MediaQuery.of(context).size.height - 200,
                              child: Padding(
                                padding: EdgeInsetsGeometry.all(10),
                                child: SfCartesianChart(
                                  enableAxisAnimation: true,
                                  plotAreaBorderWidth: 1,
                                  margin: EdgeInsets.only(top: 80),
                                  trackballBehavior: _trackballBehavior,
                                  // zoomPanBehavior: _zoomPanBehavior,
                                  crosshairBehavior: _crosshairBehavior,
                                  onTrackballPositionChanging:
                                      (TrackballArgs trackballArgs) {
                                        if (trackballArgs
                                                .chartPointInfo
                                                .chartPoint !=
                                            null) {
                                          setState(() {
                                            final point = trackballArgs
                                                .chartPointInfo
                                                .chartPoint;
                                            openPrice = point?.open;
                                            highPrice = point?.high;
                                            lowPrice = point?.low;
                                            closePrice = point?.close;
                                          });
                                        }
                                      },
                                  onCrosshairPositionChanging: (crosshairArgs) {
                                    crosshairArgs.value;
                                  },

                                  series: <CandleSeries>[
                                    CandleSeries<CandleOHLC, DateTime>(
                                      enableTooltip: true,
                                      dataSource: objects,
                                      xValueMapper: (CandleOHLC wick, _) {
                                        int x = int.parse(wick.time.toString());
                                        DateTime time =
                                            DateTime.fromMillisecondsSinceEpoch(
                                              x,
                                            );
                                        return time;
                                      },
                                      lowValueMapper: (CandleOHLC wick, _) =>
                                          wick.low,
                                      highValueMapper: (CandleOHLC wick, _) =>
                                          wick.high,
                                      openValueMapper: (CandleOHLC wick, _) =>
                                          wick.open,
                                      closeValueMapper: (CandleOHLC wick, _) =>
                                          wick.close,
                                    ),
                                  ],
                                  primaryXAxis: DateTimeAxis(
                                    initialVisibleMinimum:
                                        DateTime.fromMillisecondsSinceEpoch(
                                          int.parse(objects[0].time.toString()),
                                        ),
                                    initialVisibleMaximum:
                                        DateTime.fromMillisecondsSinceEpoch(
                                          int.parse(
                                            objects[objects.length - 1].time
                                                .toString(),
                                          ),
                                        ),
                                    intervalType: DateTimeIntervalType.auto,
                                    minorGridLines: const MinorGridLines(
                                      width: 0,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            Positioned(
                              top: 0, // Distance from the top edge of the Stack
                              left:
                                  0, // Distance from the left edge of the Stack
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          DropdownButton(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            value: selectedTimeframe ?? '1D',
                                            items: timeframes.map((
                                              String value,
                                            ) {
                                              return DropdownMenuItem<String>(
                                                value: value,
                                                child: Text(value),
                                              );
                                            }).toList(),
                                            onChanged: (value) {
                                              _setTimeframe(value ?? "");
                                            },
                                          ),

                                          SizedBox.shrink(),
                                          TextButton(
                                            onPressed: () {
                                              showBottomSheet(context, coins);
                                            },
                                            child: Row(
                                              children: [
                                                Text(
                                                  selectedSymbol
                                                          ?.toUpperCase() ??
                                                      "Select Network",
                                                  style: const TextStyle(
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(width: 5.0),
                                                Icon(
                                                  Icons.arrow_drop_down,
                                                  size: 14.0,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Padding(
                                      padding: EdgeInsetsGeometry.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: SizedBox(
                                        width: MediaQuery.of(
                                          context,
                                        ).size.width,
                                        child: Text(
                                          "O:${openPrice ?? '-'} H:$highPrice L:$lowPrice C:$closePrice",
                                          textAlign: TextAlign.left,
                                          style: TextStyle(fontSize: 11),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );

                      case TradeError():
                        return Center(
                          child: Column(
                            children: [
                              Text(state.message),
                              ElevatedButton(
                                onPressed: _onLoadOHLCData,
                                child: Text("Reload"),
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
          ],
        ),
      ),
    );
  }
}
