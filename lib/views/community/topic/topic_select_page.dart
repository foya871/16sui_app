import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

class TopicSelectPage extends StatefulWidget {
  const TopicSelectPage({
    super.key,
    required this.success,
  });

  final Function success;

  @override
  State createState() => _TopicSelectPageState();
}

class _TopicSelectPageState extends State<TopicSelectPage> {
  final _pageSize = 100;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);
  var topics = <CommunityTopicModel>[];
  var topicNum = 0;

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    var result = await Api.getCommunityTopic();

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  _notifyItemChanged(int position) {
    setState(() {
      bool selected = _pagingController.itemList?[position].selected ?? false;
      CommunityTopicModel? topic = _pagingController.itemList?[position];
      if (selected) {
        topics.remove(topic);
      } else {
        if (topicNum >= 3) {
          EasyToast.show('最多选择3个话题');
          return;
        }
      }
      _pagingController.itemList?[position].selected = !selected;
      if (_pagingController.itemList?[position].selected == true) {
        topics.add(topic!);
      }

      topicNum = topics.length;
    });
  }

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: COLOR.transparent,
      title: Text(
        '选择话题',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.black,
          fontSize: 18.w,
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Flex(
        direction: Axis.vertical,
        children: <Widget>[
          Expanded(
            child: KeepAliveWrapper(
              child: RefreshIndicator(
                onRefresh: () => Future.sync(
                  () => _pagingController.refresh(),
                ),
                child: PagedListView<int, CommunityTopicModel>(
                  padding: EdgeInsets.only(top: 10.w),
                  addAutomaticKeepAlives: true,
                  pagingController: _pagingController,
                  builderDelegate:
                      PagedChildBuilderDelegate<CommunityTopicModel>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) {
                      return Stack(
                        alignment: Alignment.topRight,
                        children: <Widget>[
                          Container(
                            width: double.infinity,
                            height: 55.w,
                            decoration: BoxDecoration(
                              color: COLOR.color_f3f5f8,
                              border: Border.all(
                                color: item.selected == true
                                    ? COLOR.color_63d2ff
                                    : COLOR.color_f3f5f8,
                                width: 1.w,
                              ),
                              borderRadius: BorderRadius.circular(5.w),
                            ),
                            child: Row(
                              children: <Widget>[
                                ImageView(
                                  src: item.logo ?? '',
                                  width: 88.w,
                                  height: 40.w,
                                  borderRadius: BorderRadius.circular(3.w),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      '#${item.name}',
                                      style: TextStyle(
                                        color: COLOR.black,
                                        fontSize: 15.w,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Row(
                                      children: <Widget>[
                                        Text(
                                          '${Utils.numFmtCh(item.postNum ?? 0)}个帖子',
                                          style: TextStyle(
                                            color: COLOR.color_8e8e93,
                                            fontSize: 12.w,
                                          ),
                                        ),
                                        Text(
                                          '${Utils.numFmt(item.watchNum ?? 0)}浏览',
                                          style: TextStyle(
                                            color: COLOR.color_8e8e93,
                                            fontSize: 12.w,
                                          ),
                                        ).marginOnly(left: 15.w),
                                        Text(
                                          '${Utils.numFmt(item.subscribeNum ?? 0)}关注',
                                          style: TextStyle(
                                            color: COLOR.color_8e8e93,
                                            fontSize: 12.w,
                                          ),
                                        ).marginOnly(left: 15.w),
                                      ],
                                    ).marginOnly(top: 3.w),
                                  ],
                                ).marginOnly(left: 5.w),
                              ],
                            ).marginOnly(left: 10.w, right: 10.w),
                          ),
                          if (item.selected == true)
                            Image.asset(
                              AppImagePath.community_topic_selected,
                              width: 18.w,
                              height: 18.w,
                            ),
                        ],
                      )
                          .marginOnly(left: 12.w, right: 12.w, bottom: 10.w)
                          .onOpaqueTap(() {
                        _notifyItemChanged(index);
                      });
                    },
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: 40.w,
            decoration: BoxDecoration(
              color: COLOR.color_63d2ff,
              borderRadius: BorderRadius.circular(20.w),
            ),
            child: Center(
              child: Text(
                '确定',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 15.w,
                ),
              ),
            ),
          ).marginOnly(left: 15.w, right: 15.w, bottom: 20.w).onOpaqueTap((){
            var list = <CommunityTopicModel>[];
            for (int i = 0; i < topics.length; i++) {
              if (topics[i].selected == true) {
                list.add(topics[i]);
              }
            }
            widget.success(List<CommunityTopicModel>.from(list));
            Get.back();
          }),
        ],
      ),
    );
  }
}
