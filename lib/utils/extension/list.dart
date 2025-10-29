extension DigiplusList on List {
  int pageIndex({int pageSize = 10}) {
    return (length / 10).toInt() + 1;
  }
}
