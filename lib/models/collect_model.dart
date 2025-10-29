class CollectModel {
  String uid = '';
  int theaterId = 0;
  int chapterId = 0;
  String theaterName = '';
  String coverImg = '';
  int lastChapter = 0;
  int currentChapter = 0;
  String keyWords = '';
  String chapterTitle = '';
  bool autoUnlock = false;
  String collectTime = '';
  String language = '';

  CollectModel.fromJson(Map<String, dynamic> map) {
    uid = map['uid'] ?? '';
    theaterId = map['theaterId'] ?? 0;
    chapterId = map['chapterId'] ?? 0;
    theaterName = map['theaterName'] ?? '';
    coverImg = map['coverImg'] ?? '';
    lastChapter = map['lastChapter'] ?? 0;
    currentChapter = map['currentChapter'] ?? 0;
    keyWords = map['keyWords'] ?? '';
    chapterTitle = map['chapterTitle'] ?? '';
    autoUnlock = map['autoUnlock'] ?? false;
    collectTime = map['collectTime'] ?? '';
    language = map['language'] ?? '';
  }
}
