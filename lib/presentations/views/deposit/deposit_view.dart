import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ravexchangeapp/utils/constants/StorageName.dart';
import 'package:ravexchangeapp/utils/storage/Storage.dart';

class DepositView extends StatefulWidget {
  const DepositView({super.key});
  @override
  // ignore: library_private_types_in_public_api
  _DepositViewState createState() => _DepositViewState();
}

class _DepositViewState extends State<DepositView> {
  @override
  initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String balance = "";

    void saveBalance(BuildContext context) async {
      final String source = await Storage.getString(
        LOCALSTORAGENAME.savedBalance.name,
      );

      final int currentBalance = int.parse(source);
      final int intBalance = int.parse(balance);

      setState(() {
        Storage.setString(
          LOCALSTORAGENAME.savedBalance.name,
          (currentBalance + intBalance).toString(),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Deposit')),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Spacer(),
            SizedBox(child: Text("Enter deposit amount")),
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
                  labelText: 'Amount on USD',
                ),
                onChanged: (value) {
                  // Handle input change if needed
                  balance = value;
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
                    saveBalance(context);
                    Navigator.pop(context);
                  },
                  child: SizedBox(
                    height: 60,
                    child: Center(
                      child: Text('Deposit', style: TextStyle(fontSize: 18)),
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
