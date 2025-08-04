import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/comment/comment_cell.dart';
import 'package:years_old_16/views/community/community_page_controller.dart';

import '../../../components/ad/ad_enum.dart';

class CommentPage extends StatefulWidget {
  const CommentPage({
    super.key,
    required this.dynamicId,
    required this.parentId,
    required this.isDetail,
  });

  final int dynamicId;
  final int parentId;
  final bool isDetail;

  @override
  State createState() => _CommentPageState();
}

class _CommentPageState extends State<CommentPage> {
  final _pageSize = 100;
  final PagingController<int, CommentDynamicModel> _pagingController =
      PagingController(firstPageKey: 1);
  final controller = Get.isRegistered<CommunityPageController>()
      ? Get.find<CommunityPageController>()
      : Get.put(CommunityPageController());

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<CommentDynamicModel>? result = await Api.getCommentList(
      dynamicId: widget.dynamicId,
      parentId: widget.parentId,
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    final ad = AdUtils().getAdInfo(AdApiType.COMMENT_TEXT);
    if (ad != null) {
      var comment = CommentDynamicModel.fromJson({});
      var creator = CreatorModel.fromJson({});
      comment.adComment = true;
      creator.logo = ad.adImage;
      creator.nickName = ad.adName;
      comment.content = ad.adDescription;
      comment.createdAt = "";
      comment.jumpUrl = ad.adJump;
      comment.adId = ad.adId;
      comment.creator = creator;
      result.insert(0, comment);
    }

    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  _buildInput() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.only(left: 14.w, right: 14.w, bottom: 9.w),
          color: COLOR.transparent,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Container(
                  width: 345.w,
                  height: 35.w,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                      color: COLOR.color_f3f5f8,
                      borderRadius: BorderRadius.circular(18.w)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '请输入…',
                        style: TextStyle(
                          color: COLOR.color_9B9B9B,
                          fontSize: 13.w,
                        ),
                      ).marginOnly(left: 15.w),
                      Image.asset(
                        AppImagePath.community_comment_send,
                        width: 24.w,
                        height: 24.w,
                        fit: BoxFit.fill,
                      ).marginOnly(right: 15.w),
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.focusNode.requestFocus();
                }),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 300.w,
                      height: 35.w,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                          color: COLOR.color_f3f5f8,
                          borderRadius: BorderRadius.circular(18.w)),
                      child: ValueListenableBuilder(
                          valueListenable: controller.defaultText,
                          builder: (context, value, child) {
                            return TextField(
                              focusNode: controller.focusNode,
                              maxLines: 1,
                              style: TextStyle(
                                color: COLOR.black,
                                fontSize: 13.w,
                              ),
                              controller: controller.commTextController,
                              onSubmitted: (value) {
                                controller.addReply(widget.dynamicId,
                                    widget.parentId, widget.parentId);
                              },
                              decoration: InputDecoration(
                                  contentPadding:
                                      EdgeInsets.only(bottom: 11.w, left: 15.w),
                                  hintText: value,
                                  hintStyle: TextStyle(
                                    color: COLOR.color_9B9B9B,
                                    fontSize: 13.w,
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0))),
                                  focusedBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0)))),
                            );
                          }),
                    ),
                    Image.asset(
                      AppImagePath.community_comment_send,
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                    ).onOpaqueTap(() {
                      controller.addReply(
                          widget.dynamicId, widget.parentId, widget.parentId);
                    }).marginOnly(left: 10.w),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.all(15.w),
              child: SizedBox(width: 15.w),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  '全部评论',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15.w),
              child: Image.asset(
                AppImagePath.community_close,
                width: 18.w,
                height: 18.w,
              ),
            ).onOpaqueTap(() {
              Navigator.pop(context);
            }),
          ],
        ),
        Expanded(
          child: KeepAliveWrapper(
            child: RefreshIndicator(
              onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
              child: PagedListView<int, CommentDynamicModel>(
                padding: EdgeInsets.only(top: 0.w),
                addAutomaticKeepAlives: true,
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<CommentDynamicModel>(
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) {
                    return CommentCell(
                      model: item,
                      isDetail: widget.isDetail,
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        _buildInput(),
      ],
    ).onOpaqueTap(() {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }
}
