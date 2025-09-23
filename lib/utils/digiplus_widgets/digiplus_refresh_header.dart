import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class DigiplusRefreshHeader extends StatelessWidget {
  const DigiplusRefreshHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomHeader(
      builder: (context, mode) {
        String title = '';

        if (mode == RefreshStatus.idle) {
          title = local(context).pull_down_refresh;
        } else if (mode == RefreshStatus.refreshing) {
          // title = CupertinoActivityIndicator();
          title = local(context).refreshing;
        } else if (mode == RefreshStatus.canRefresh) {
          title = local(context).release_to_refresh;
        } else if (mode == RefreshStatus.completed) {
          title = local(context).refresh_completed;
        }
        return initView(title);
      },
    );
  }

  //
  Widget initView(String title) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset('assets/images/logo/logo_refresh.png'),
        16.heightSpace(),
        Text(title, style: inter400_12_50),
        16.heightSpace(),
      ],
    );
  }
}
