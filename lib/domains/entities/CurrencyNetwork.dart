// ignore_for_file: file_names

import 'package:ravexchangeapp/domains/entities/CurrencyAsset.dart';

class CurrencyNetwork {
  String? code;
  String? networkName;
  String? network;
  String? protocol;
  bool? defaults;
  bool? isEnsAvailable;
  bool? payinEnabled;
  bool? payOutEnabled;
  String? precisionPayout;
  String? payoutFee;
  bool? payoutIsPaymentId;
  bool? payinPaymentId;
  int? payinConfirmations;
  String? contactAddress;
  String? addressRegex;
  String? lowProcessingTime;
  String? highProcessingTime;
  String? avgProcessingTime;
  String? cryptoPaymentIdName;
  String? cryptoExplorer;
  bool? isMultichain;
  CurrencyAsset? assetId;

  CurrencyNetwork({
    required this.code,
    required this.networkName,
    required this.network,
    required this.protocol,
    required this.defaults,
    required this.isEnsAvailable,
    required this.payinEnabled,
    required this.payOutEnabled,
    required this.precisionPayout,
    required this.payoutFee,
    required this.payoutIsPaymentId,
    required this.payinPaymentId,
    required this.payinConfirmations,
    required this.contactAddress,
    required this.addressRegex,
    required this.lowProcessingTime,
    required this.highProcessingTime,
    required this.avgProcessingTime,
    required this.cryptoPaymentIdName,
    required this.cryptoExplorer,
    required this.isMultichain,
    required this.assetId,
  });

  CurrencyNetwork.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    networkName = json['network_name'];
    network = json['network'];
    protocol = json['protocol'];
    defaults = json['default'];
    isEnsAvailable = json['is_ens_available'];
    payinEnabled = json['payin_enabled'];
    payOutEnabled = json['payout_enabled'];
    precisionPayout = json['precision_payout'];
    payoutFee = json['payout_fee'];
    payoutIsPaymentId = json['payout_is_payment_id'];
    payinPaymentId = json['payin_payment_id'];
    payinConfirmations = json['payin_confirmations'];
    contactAddress = json['contact_address'];
    addressRegex = json['address_regex'];
    lowProcessingTime = json['low_processing_time'];
    highProcessingTime = json['high_processing_time'];
    avgProcessingTime = json['avg_processing_time'];
    cryptoPaymentIdName = json['crypto_payment_id_name'];
    cryptoExplorer = json['crypto_explorer'];
    isMultichain = json['is_multichain'];
    assetId = json['asset_id'] != null
        ? CurrencyAsset.fromJson(json['asset_id'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['network_name'] = networkName;
    data['network'] = network;
    data['protocol'] = protocol;
    data['default'] = defaults;
    data['is_ens_available'] = isEnsAvailable;
    data['payin_enabled'] = payinEnabled;
    data['payout_enabled'] = payOutEnabled;
    data['precision_payout'] = precisionPayout;
    data['payout_fee'] = payoutFee;
    data['payout_is_payment_id'] = payoutIsPaymentId;
    data['payin_payment_id'] = payinPaymentId;
    data['payin_confirmations'] = payinConfirmations;
    data['contact_address'] = contactAddress;
    data['address_regex'] = addressRegex;
    data['low_processing_time'] = lowProcessingTime;
    data['high_processing_time'] = highProcessingTime;
    data['avg_processing_time'] = avgProcessingTime;
    data['crypto_payment_id_name'] = cryptoPaymentIdName;
    data['crypto_explorer'] = cryptoExplorer;
    data['is_multichain'] = isMultichain;
    data['asset_id'] = assetId?.toJson() ?? {};

    return data;
  }
}
