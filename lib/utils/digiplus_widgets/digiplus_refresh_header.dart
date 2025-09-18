import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class DigiplusRefreshHeader extends StatelessWidget {
  const DigiplusRefreshHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomHeader(
      builder: (context, mode) {
        Widget body;
        if (mode == RefreshStatus.idle) {
          body = Text("pull down refresh");
        } else if (mode == RefreshStatus.refreshing) {
          body = CupertinoActivityIndicator();
        } else if (mode == RefreshStatus.canRefresh) {
          body = Text("release to refresh");
        } else if (mode == RefreshStatus.completed) {
          body = Text("refreshCompleted!");
        }
        return initView();
      },
    );
  }

  //
  Widget initView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset('assets/images/logo/logo_refresh.png'),
        16.heightSpace(),
        Text('loading......', style: inter400_12_50),
        16.heightSpace(),
      ],
    );
  }
}
