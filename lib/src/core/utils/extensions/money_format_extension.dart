extension MoneyFormat on int {
  String toMoney() {
    final str = toString();
    final buffer = StringBuffer();

    int count = 0;

    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
      count++;

      if (count == 3 && i != 0) {
        buffer.write(' ');
        count = 0;
      }
    }

    return buffer.toString().split('').reversed.join();
  }
}
