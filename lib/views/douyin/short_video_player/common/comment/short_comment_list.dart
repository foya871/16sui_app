import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../components/no_more/no_data.dart';
import '../../../../../components/no_more/no_more.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/consts.dart';
import '../../../../../utils/extension.dart';
import '../../../../player/views/av_player_loading.dart';
import 'short_comment_fake_input.dart';
import 'short_comment_parent_widget.dart';

class ShortCommentList extends StatefulWidget {
  final int videoId;

  const ShortCommentList(this.videoId, {super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortCommentList> {
  static const int pageSize = 60;
  late final PagingController<int, CommentModel> _pagingController;

  @override
  void initState() {
    _pagingController = PagingController(firstPageKey: Consts.pageFirst);
    _pagingController.addPageRequestListener(_fetchComments);
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  void _onSendSuccess(CommentModel fake) {
    setState(() {
      _pagingController.itemList?.add(fake);
    });
  }

  void _fetchComments(int page) async {
    // final resp = await Api.getVideoComment(
    //     videoId: widget.videoId, page: page, pageSize: pageSize);
    // if (resp == null) {
    //   _pagingController.error = '';
    // } else {
    //   if (resp.length < pageSize) {
    //     _pagingController.appendLastPage(resp);
    //   } else {
    //     _pagingController.appendPage(resp, page + 1);
    //   }
    // }
  }

  Widget _buildComments() => PagedListView<int, CommentModel>(
        pagingController: _pagingController,
        padding: EdgeInsets.zero,
        builderDelegate: PagedChildBuilderDelegate<CommentModel>(
          noMoreItemsIndicatorBuilder: (_) => const NoMore(),
          noItemsFoundIndicatorBuilder: (_) => const NoData(),
          firstPageProgressIndicatorBuilder: (_) => const AvPlayerLoading(),
          firstPageErrorIndicatorBuilder: (_) => Container(),
          newPageErrorIndicatorBuilder: (_) => Container(),
          itemBuilder: (context, item, index) {
            return ShortCommentParentWidget(item).marginBottom(15.w);
          },
        ),
      );

  @override
  Widget build(BuildContext context) => Container(
        color: COLOR.white,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildComments().marginBottom(ScreenUtil().bottomBarHeight + 40.w),
            Positioned.fill(
              child: ShortCommentFakeInput(
                widget.videoId,
                onSendSuccess: _onSendSuccess,
              ).bottomCenter,
            ),
          ],
        ),
      );
}
