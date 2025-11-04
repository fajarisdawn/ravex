class Currency {
  String? fullName;
  bool? crypto;
  bool? payinEnabled;
  bool? payoutEnabled;
  bool? transferEnabled;
  bool? transferToWalletEnabled;
  bool? transferToExchangeEnabled;
  bool? manualFiatPayinEnabled;
  bool? manualFiatPayOutEnabled;
  String? sign;
  String? cryptoPaymentIdName;
  String? cryptoExplorer;
  String? precisionTransfer;
  bool? delisted;
  List? networks;

  Currency({
    required this.fullName,
    required this.crypto,
    required this.payinEnabled,
    required this.payoutEnabled,
    required this.transferEnabled,
    required this.transferToWalletEnabled,
    required this.transferToExchangeEnabled,
    required this.manualFiatPayinEnabled,
    required this.manualFiatPayOutEnabled,
    required this.sign,
    required this.cryptoPaymentIdName,
    required this.cryptoExplorer,
    required this.precisionTransfer,
    required this.delisted,
    required this.networks,
  });

  Currency.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    crypto = json['crypto'];
    payinEnabled = json['payin_enabled'];
    payoutEnabled = json['payout_enabled'];
    transferEnabled = json['transfer_enabled'];
    transferToWalletEnabled = json['transfer_to_wallet_enabled'];
    transferToExchangeEnabled = json['transfer_to_exchange_enabled'];
    manualFiatPayinEnabled = json['manual_fiat_payin_enabled'];
    manualFiatPayOutEnabled = json['manual_fiat_payout_enabled'];
    sign = json['sign'];
    cryptoPaymentIdName = json['crypto_payment_id_name'];
    cryptoExplorer = json['crypto_explorer'];
    precisionTransfer = json['precision_transfer'];
    delisted = json['delisted'];
    networks = json['networks'] as List?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['full_name'] = fullName;
    data['crypto'] = crypto;
    data['payin_enabled'] = payinEnabled;
    data['payout_enabled'] = payoutEnabled;
    data['transfer_enabled'] = transferEnabled;
    data['transfer_to_wallet_enabled'] = transferToWalletEnabled;
    data['transfer_to_exchange_enabled'] = transferToExchangeEnabled;
    data['manual_fiat_payin_enabled'] = manualFiatPayinEnabled;
    data['manual_fiat_payout_enabled'] = manualFiatPayOutEnabled;
    data['sign'] = sign;
    data['crypto_payment_id_name'] = cryptoPaymentIdName;
    data['crypto_explorer'] = cryptoExplorer;
    data['precision_transfer'] = precisionTransfer;
    data['delisted'] = delisted;
    data['networks'] = networks;
    return data;
  }
}
