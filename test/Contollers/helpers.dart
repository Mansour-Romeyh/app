extension ToFixedPlace on num {
  double toFixedPlace([int fractionDigits = 1]) {
    return double.parse(this.toStringAsFixed(fractionDigits));
  }
}
