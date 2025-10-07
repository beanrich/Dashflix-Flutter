import 'dart:math';

extension DigiplusString on String {
  // 生成亂數字符串
  String random(int len) {
    var r = Random();
    return String.fromCharCodes(
      List.generate(len, (index) => r.nextInt(33) + 89),
    );
  }
}
