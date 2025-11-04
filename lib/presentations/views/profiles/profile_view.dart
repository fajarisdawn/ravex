// ignore_for_file: unnecessary_import

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ravexchangeapp/presentations/bloc/CurrencyBloc.dart';
import 'package:ravexchangeapp/presentations/views/deposit/deposit_view.dart';
import 'package:ravexchangeapp/presentations/views/withdraw/withdraw_view.dart';
import 'package:ravexchangeapp/utils/constants/StorageName.dart';
import 'package:ravexchangeapp/utils/storage/Storage.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});
  @override
  // ignore: library_private_types_in_public_api
  _ProfileViewState createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  String? selectedCurrency;
  List<String> currencies = [];
  String? equity = "0";

  @override
  void initState() {
    updateBalance();
    final currencyBloc = context.read<CurrencyBloc>();
    currencyBloc.add(FetchCurrencyEvent());

    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    updateBalance();
  }

  Future<void> updateBalance() async {
    await Future.delayed(Duration(seconds: 1));
    final savedBalance = await Storage.getString(
      LOCALSTORAGENAME.savedBalance.name,
    );

    final savedCurrency = await Storage.getString(
      LOCALSTORAGENAME.savedCurrency.name,
    );

    setState(() {
      equity = savedBalance;
      selectedCurrency = savedCurrency;
    });
  }

  void setCurrency(String currency) {
    setState(() {
      selectedCurrency = currency;
      Storage.setString(LOCALSTORAGENAME.savedCurrency.name, currency);
    });
  }

  void setCurrencies(List<String> objects) {
    setState(() {
      currencies = objects;
    });
  }

  void showBottomSheet(BuildContext context, List<String> items) {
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
                        title: Text(item),
                        onTap: () {
                          setCurrency(item);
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
      appBar: AppBar(title: Text("Profile")),
      body: RefreshIndicator(
        onRefresh: updateBalance,
        child: Column(
          children: [
            const SizedBox(height: 15.0),
            const SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Text(
                  'Equity',
                  style: TextStyle(
                    fontSize: 12.0,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Icon(Icons.arrow_upward, color: Colors.green, size: 16.0),
                    SizedBox(width: 5.0),
                    Text(
                      'Rp $equity',
                      style: TextStyle(
                        fontSize: 24.0,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15.0),
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Text(
                      'Balance',
                      style: TextStyle(
                        fontSize: 12.0,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(width: 5.0),

                    Text(
                      'Rp 1.234.567',
                      style: TextStyle(
                        fontSize: 12.0,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  SizedBox(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amberAccent,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () => {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => DepositView(),
                          ),
                        ),
                      },
                      child: Text("Deposit"),
                    ),
                  ),
                  SizedBox(
                    child: OutlinedButton(
                      onPressed: () => {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => WithdrawView(),
                          ),
                        ),
                      },
                      child: Text("Withdraw"),
                    ),
                  ),
                  SizedBox(
                    child: OutlinedButton(
                      onPressed: () => {},
                      child: Text("Transfer"),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: SizedBox(child: Text("DEFAULT CURRENCY")),
                  ),

                  TextButton(
                    onPressed: () {
                      showBottomSheet(context, currencies);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedCurrency?.toUpperCase() ?? "Select Network",
                          style: const TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Icon(Icons.arrow_drop_down, size: 14.0),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            BlocBuilder(
              bloc: context.read<CurrencyBloc>(),
              builder: (context, state) {
                if (state is ObjectLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ObjectLoaded) {
                  if (currencies.isEmpty) {
                    currencies = state.objects;
                    selectedCurrency ??= state.object;
                  }

                  return SizedBox.shrink();

                  // return Expanded(
                  //   child: ListView.builder(
                  //     itemCount: currencies.length,
                  //     itemBuilder: (context, index) {
                  //       return ListTile(title: Text(currencies[index]));
                  //     },
                  //   ),
                  // );
                } else if (state is ObjectError) {
                  return Center(child: Text(state.message));
                }
                return const Center(child: Text('Unknown state'));
              },
            ),
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     context.read<CurrencyBloc>().add(FetchCurrencyEvent());
      //   },
      //   tooltip: 'Fecth Currencies',
      //   child: const Icon(Icons.download),
      // ),
    );
  }
}
