import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../../components/diolog/dialog.dart';
import '../../../../../components/diolog/loading/loading_view.dart';
import '../../../../../components/image_view.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../http/api/api.dart';
import '../../../../../utils/logger.dart';

class NovelDetailReadFavoriteView extends StatefulWidget {
  final int fictionId;
  final bool isFavorite;
  final Function(bool) onFavoriteChanged;

  const NovelDetailReadFavoriteView(
      {super.key,
      required this.fictionId,
      required this.isFavorite,
      required this.onFavoriteChanged});

  @override
  State<NovelDetailReadFavoriteView> createState() =>
      _NovelDetailReadFavoriteViewState();
}

class _NovelDetailReadFavoriteViewState
    extends State<NovelDetailReadFavoriteView> {
  var isFavorite = false.obs;

  /// 收藏/取消收藏 小说
  Future<void> novelFavoriteOrCancel() async {
    try {
      await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            final response = await Api.novelFavoriteOrCancel(
                fictionId: [widget.fictionId], isLike: !isFavorite.value);
            if (response) {
              isFavorite.value = !isFavorite.value;
              widget.onFavoriteChanged(isFavorite.value);
              showToast('收藏成功');
            } else {
              throw Exception('操作失败');
            }
          });
    } catch (e) {
      logger.e('收藏/取消收藏错误: $e');
    }
  }

  @override
  void initState() {
    isFavorite.value = widget.isFavorite;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant NovelDetailReadFavoriteView oldWidget) {
    if (oldWidget.isFavorite != widget.isFavorite) {
      isFavorite.value = widget.isFavorite;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return ImageView(
      src: AppImagePath.comics_collect,
      width: 40.w,
      height: 40.w,
    ).marginBottom(150.w).onOpaqueTap(novelFavoriteOrCancel);
  }
}
