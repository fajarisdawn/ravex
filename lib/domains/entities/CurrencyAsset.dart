class CurrencyAsset {
  String? contactAddress;

  CurrencyAsset({required this.contactAddress});

  CurrencyAsset.fromJson(Map<String, dynamic> json) {
    contactAddress = json['contact_address'];
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = <String, dynamic>{};
    data['contact_address'] = contactAddress;
    return data;
  }
}
