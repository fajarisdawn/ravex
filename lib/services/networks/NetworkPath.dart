enum NetworkPath {
  currencies("/simple/supported_vs_currencies"),
  coins("/coins");

  final String rawValue;
  const NetworkPath(this.rawValue);
}
