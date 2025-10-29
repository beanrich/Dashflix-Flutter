class WatchHistoryModel {
  String historyId = '';
  String uid = '';
  int theaterId = 0;
  int chapterId = 0;
  String chapterTitle = '';
  int duration = 0;
  String videoDuration = '';
  String progress = '';
  String deviceId = '';
  String language = '';
  String playUuid = '';
  String playPage = '';
  int sourceType = 0;
  int appId = 0;
  bool isGoldenPass = false;
  String createTime = '';
  String theaterName = '';
  String coverImg = '';
  int lastChapter = 0;
  int currentChapter = 0;
  String keyWords = '';

  WatchHistoryModel.fromJson(Map<String, dynamic> map) {
    historyId = map['historyId'] ?? '';
    uid = map['uid'] ?? '';
    theaterId = map['theaterId'] ?? 0;
    chapterId = map['chapterId'] ?? 0;
    chapterTitle = map['chapterTitle'] ?? '';
    duration = map['duration'] ?? 0;
    videoDuration = map['videoDuration'] ?? '';
    progress = map['progress'] ?? '';
    deviceId = map['deviceId'] ?? '';
    language = map['language'] ?? '';
    playUuid = map['playUuid'] ?? '';
    playPage = map['playPage'] ?? '';
    sourceType = map['sourceType'] ?? 0;
    appId = map['appId'] ?? 0;
    isGoldenPass = map['isGoldenPass'] ?? false;
    createTime = map['createTime'] ?? '';

    theaterName = map['theaterName'] ?? '';
    coverImg = map['coverImg'] ?? '';
    lastChapter = map['lastChapter'] ?? 0;
    currentChapter = map['currentChapter'] ?? 0;
    keyWords = map['keyWords'] ?? '';
  }
}
