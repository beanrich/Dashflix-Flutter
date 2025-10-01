// Bonus 獲取紀錄
class BonusAcquisitionHistoryModel {
  String recordId = '';
  int coinAmount = 0;
  String recordType = '';
  int createdAt = 0;

  BonusAcquisitionHistoryModel();
  BonusAcquisitionHistoryModel.fromJson(Map<String, dynamic> map) {
    recordId = map['recordId'] ?? '';
    coinAmount = map['coinAmount'] ?? 0;
    recordType = map['recordType'] ?? '';
    createdAt = map['createdAt'] ?? 0;
  }
}
