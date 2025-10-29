import 'package:dashflix/models/advertisement/advertisement_config_model.dart';
import 'package:dashflix/models/advertisement/advertisement_launch_model.dart';
import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/models/search_hint_text_model.dart';
import 'package:dashflix/models/update_model.dart';
import 'package:dashflix/models/home_channel_media_model.dart';
import 'package:dashflix/models/home_channel_model.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:flutter/material.dart';

//
// BuildContext? globalContext;

// 啟動廣告
LaunchAdvertisementModel launchAdvertisement = LaunchAdvertisementModel();

// 反饋
NewsModel newsFeedback = NewsModel();
NewsModel newsPrivacyPolicy = NewsModel(); // 隱私協議
NewsModel newsUserAgreement = NewsModel(); // 用戶

//
UpdateModel updateModel = UpdateModel();

// 搜索提示詞
List<SearchHintTextModel> searchHintItems = [];

// 首頁頻道列表
List<HomeChannelModel> homeChannelItems = [];
List<HomeChannelMediaModel> homeFirstChannelMediaItems = [];

//
AdvertisementConfigModel firebaseAdvertisements = AdvertisementConfigModel();

// 首頁頻道視頻列表
List<List<HomeChannelMediaModel>> homeChannelMediaItems = [];

// 短劇
List<HomeChannelColumnModel> shortItems = [];
