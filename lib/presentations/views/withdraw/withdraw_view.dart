import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:localstorage/localstorage.dart';

class WithdrawView extends StatefulWidget {
  const WithdrawView({super.key});
  @override
  // ignore: library_private_types_in_public_api
  _WithdrawViewState createState() => _WithdrawViewState();
}

class _WithdrawViewState extends State<WithdrawView> {
  @override
  Widget build(BuildContext context) {
    String amount = "";

    void onWithdraw(BuildContext context) {
      final String balance = localStorage.getItem('deposit_balance') ?? '0';
      final intBalance = int.parse(balance);
      final int intAmount = int.parse(amount);

      setState(() {
        localStorage.setItem(
          'deposit_balance',
          (intBalance - intAmount).toString(),
        );
      });

      Navigator.pop(context);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Withdraw')),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Spacer(),
            SizedBox(child: Text("Enter withdraw amount")),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.all(15.0),
              child: TextField(
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter
                      .digitsOnly, // Restricts input to digits only
                ],
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Payment Method',
                ),
                onChanged: (value) {
                  // Handle input change if needed
                  amount = value;
                },
                onEditingComplete: () {
                  FocusScope.of(context).unfocus();
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15.0),
              child: TextField(
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter
                      .digitsOnly, // Restricts input to digits only
                ],
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Amount on USD',
                ),
                onChanged: (value) {
                  // Handle input change if needed
                  amount = value;
                },
                onEditingComplete: () {
                  FocusScope.of(context).unfocus();
                },
              ),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amberAccent,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    onWithdraw(context);
                  },
                  child: SizedBox(
                    height: 60,
                    child: Center(
                      child: Text('Withdraw', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
