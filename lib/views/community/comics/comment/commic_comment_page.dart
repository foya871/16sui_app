import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/image_upload/image_comm.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comic_comment_dynamic_model.dart';
import 'package:years_old_16/model/comment/comic_comment_send_model.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/comics/comment/commic_comment_cell.dart';
import 'package:years_old_16/views/community/comics/comment/debounce_click.dart';

class CommentPage extends StatefulWidget {
  const CommentPage({
    super.key,
    required this.dynamicId,
    required this.parentId,
    required this.nickName,
  });

  final int dynamicId;
  final int parentId;
  final String nickName;

  @override
  State createState() => _CommentPageState();
}

class _CommentPageState extends State<CommentPage> {
  final _pageSize = 40;
  final PagingController<int, CommicCommentDynamicModel> _pagingController =
      PagingController(firstPageKey: 1);

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('回复');
  var params = ComicCommentSendModel.fromJson({});
  var image = '';

  final debounceClick = DebounceClick(milliseconds: 1000);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
    defaultText.value = '回复 ${widget.nickName}：';
  }

  @override
  void dispose() {
    focusNode.dispose();
    commTextController.dispose();
    showComm.dispose();
    defaultText.dispose();
    super.dispose();
  }

  Future _initListData(int pageKey) async {
    List<CommicCommentDynamicModel>? result = await Api.getComicCommentList(
      dynamicId: widget.dynamicId,
      parentId: widget.parentId,
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  Future addReply(int dynamicId, int parentId, int topId) async {
    params.content = commTextController.text;
    params.img = image;
    if (params.content!.isEmpty && params.img!.isEmpty) {
      EasyToast.show('评论内容与图片不能为空');
      return;
    }

    params.comicsId = dynamicId;
    params.parentId = parentId;
    params.topId = topId;

    debounceClick.run(() async {
      final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.commicSaveComment(model: params);
        },
      );

      if (result) {
        params = ComicCommentSendModel.fromJson({
          'parentId': 0,
          'topId': 0,
        });
        EasyToast.show('评论成功,请等待审核!');
      }
      params.content = '';
      params.img = '';
      commTextController.text = '';
      image = '';
      defaultText.value = '请输入…';
      focusNode.unfocus();
    });
  }

  _buildInput() {
    return ValueListenableBuilder(
      valueListenable: showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.all(10.w),
          color: COLOR.color_f3f5f8,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Container(
                  width: 355.w,
                  height: 35.w,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                      color: COLOR.white,
                      borderRadius: BorderRadius.circular(18.w)),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: ImageComm(
                            limit: 1,
                            success: (v) {
                              if (v.isNotEmpty) {
                                setState(() {
                                  image = v[0];
                                });
                                focusNode.requestFocus();
                              }
                            }),
                      ),
                      Text(
                        defaultText.value,
                        style: TextStyle(
                          color: COLOR.color_8e8e93,
                          fontSize: 13.w,
                        ),
                      ),
                    ],
                  ),
                ).onOpaqueTap(() {
                  focusNode.requestFocus();
                }),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child: Stack(children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 355.w,
                        height: 100.w,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          color: COLOR.white, //todo
                          borderRadius: BorderRadius.circular(15.w),
                        ),
                        child: Row(
                          children: <Widget>[
                            Stack(
                              children: <Widget>[
                                Container(
                                  width: 330.w,
                                  height: 100.w,
                                  clipBehavior: Clip.hardEdge,
                                  decoration: const BoxDecoration(
                                      color: COLOR.transparent),
                                  child: ValueListenableBuilder(
                                      valueListenable: defaultText,
                                      builder: (context, value, child) {
                                        return TextField(
                                          focusNode: focusNode,
                                          maxLines: 5,
                                          style: TextStyle(
                                            color: COLOR.black,
                                            fontSize: 13.w,
                                          ),
                                          controller: commTextController,
                                          onSubmitted: (value) {
                                            addReply(widget.dynamicId,
                                                widget.parentId, widget.parentId);
                                          },
                                          decoration: InputDecoration(
                                              contentPadding:
                                              EdgeInsets.all(10.w),
                                              hintText: value,
                                              hintStyle: TextStyle(
                                                color: COLOR.color_8e8e93,
                                                fontSize: 13.w,
                                              ),
                                              enabledBorder:
                                              const UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Color.fromRGBO(
                                                          0, 0, 0, 0))),
                                              focusedBorder:
                                              const UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Color.fromRGBO(
                                                          0, 0, 0, 0)))),
                                        );
                                      }),
                                ),
                                image.isNotEmpty
                                    ? Positioned(
                                  left: 10.w,
                                  bottom: 10.w,
                                  child: Stack(
                                    children: <Widget>[
                                      ImageView(
                                        src: image,
                                        width: 50.w,
                                        height: 50.w,
                                        borderRadius:
                                        BorderRadius.circular(5.w),
                                      ),
                                      Positioned(
                                        top: 2.w,
                                        right: 2.w,
                                        child: Image.asset(
                                          AppImagePath.community_add_delete,
                                          width: 13.w,
                                          height: 13.w,
                                        ).onOpaqueTap(() {
                                          setState(() {
                                            image = '';
                                          });
                                        }),
                                      ),
                                    ],
                                  ),
                                )
                                    : const SizedBox.shrink(),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    right: 10.w,
                    top: 10.w,
                    child: Image.asset(
                      AppImagePath.community_comment_send,
                      width: 16.w,
                      height: 16.w,
                    ).onOpaqueTap(() {
                      addReply(widget.dynamicId, widget.parentId,
                          widget.parentId);
                    }),
                  ),
                ],),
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
                    color: COLOR.black,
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
              child: PagedListView<int, CommicCommentDynamicModel>(
                padding: EdgeInsets.only(top: 0.w),
                addAutomaticKeepAlives: true,
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<CommicCommentDynamicModel>(
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) {
                    return CommentCell(
                      model: item,
                      nickName: widget.nickName ?? '',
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
