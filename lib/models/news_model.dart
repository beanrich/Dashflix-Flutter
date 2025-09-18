class NewsModel {
  int n_id = 0;
  String n_title = '';
  int nt_id = 0;
  int app_id = 0;
  int game_id = 0;
  String language = '';
  String n_content = '';
  String n_author = '';
  String n_date = '';
  String n_edate = '';
  String n_keywords = '';
  String n_description = '';
  String n_little_remark = '';
  int listorder = 0;
  int status = 0;
  int create_user = 0;
  String create_time = '';
  String update_time = '';

  NewsModel();
  NewsModel.fromJson(Map<String, dynamic> map) {
    n_id = map['n_id'] ?? 0;
    n_title = map['n_title'] ?? '';
    nt_id = map['nt_id'] ?? 0;
    app_id = map['app_id'] ?? 0;
    game_id = map['game_id'] ?? 0;
    language = map['language'] ?? '';
    n_content = map['n_content'] ?? '';
    n_author = map['n_author'] ?? '';
    n_date = map['n_date'] ?? '';
    n_edate = map['n_edate'] ?? '';
    n_keywords = map['n_keywords'] ?? '';
    n_description = map['n_description'] ?? '';
    n_little_remark = map['n_little_remark'] ?? '';
    listorder = map['listorder'] ?? 0;
    status = map['status'] ?? 0;
    create_user = map['create_user'] ?? 0;
    create_time = map['create_time'] ?? '';
    update_time = map['update_time'] ?? '';
  }
}
