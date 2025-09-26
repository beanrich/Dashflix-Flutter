/// Facebook登录配置
class FacebookConfig {
  /// Facebook App ID
  /// 需要在Facebook开发者控制台获取
  /// 配置位置：https://developers.facebook.com/apps/
  static const String appId = '395806793258364';
  // static const String appId = '455042242966028';

  /// Facebook App Secret (可选，主要用于服务端验证)
  /// 注意：在移动应用中通常不需要使用App Secret
  static const String appSecret = 'o9etom99qnd30ocm0o558idsj06marc8';
  // static const String appSecret = '3d10d62bed228d775d0ad9144e3dc07a';

  /// Facebook登录权限
  /// 可根据需要调整权限范围
  static const List<String> permissions = ['public_profile'];

  /// Facebook登录按钮配置
  static const bool enableExpressLogin = true; // 是否启用快捷登录
  static const bool enableTracking = false; // 是否启用追踪（需要用户同意）

  /// 配置说明：
  /// 1. 在Facebook开发者控制台创建应用：https://developers.facebook.com/apps/
  /// 2. 获取App ID并替换上面的 YOUR_FACEBOOK_APP_ID_HERE
  /// 3. 配置Android:
  ///    - 添加包名
  ///    - 添加Key Hash（开发和发布）
  ///    - 在android/app/src/main/res/values/strings.xml中添加：
  ///      <string name="facebook_app_id">YOUR_FACEBOOK_APP_ID_HERE</string>
  ///      <string name="facebook_client_token">YOUR_CLIENT_TOKEN_HERE</string>
  /// 4. 配置iOS:
  ///    - 添加Bundle ID
  ///    - 在ios/Runner/Info.plist中添加Facebook配置
  /// 5. 启用所需的权限（如email、public_profile）
}
