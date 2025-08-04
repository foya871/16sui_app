import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/views/community/community_page_controller.dart';
import 'package:years_old_16/views/community/list/community_cell.dart';
import 'package:years_old_16/views/community/widget/community_text_ad.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
    this.loadType,
    this.classify,
    this.topic,
  });

  final int dataType;
  final int? loadType;
  final String? classify;
  final String? topic;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  final _pageSize = 40;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);
  final intervalNum = AdUtils().getInsertInterval(AdApiType.TEXT);
  List<AdInfoModel> ads = AdUtils().getAdLoadInOrder(AdApiType.TEXT);

  final controller = Get.find<CommunityPageController>();

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
  }

  @override
  void didUpdateWidget(CommunityListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.topic != widget.topic && widget.dataType == 5) {
      _pagingController.refresh();
      initListData(1);
    }
  }

  Future initListData(int pageKey) async {
    List<CommunityModel>? result = [];
    if (widget.dataType == 1 || widget.dataType == 2 || widget.dataType == 3) {
      result = await Api.getDynamicList(
        loadType: widget.loadType ?? 0,
        classify: widget.classify ?? '',
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 6 ||
        widget.dataType == 7 ||
        widget.dataType == 8) {
      result = await Api.getDynamicList(
        loadType: widget.loadType ?? 0,
        attention: true,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 5) {
      result = await Api.getTopicDynamicList(
        loadType: widget.loadType ?? 0,
        topic: widget.topic ?? '',
        page: pageKey,
        pageSize: _pageSize,
      );
    }

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }

    if (_pagingController.itemList != null) {
      var list = <CommunityModel>[];
      for (final item in _pagingController.itemList!) {
        if (item.dynamicType == 2) {
          list.add(item);
        }
      }
      controller.communityList.value = list;

      var list02 = <CommunityModel>[];
      for (final item in _pagingController.itemList!) {
        if (item.dynamicType != 3 && item.dynamicType != 4) {
          list02.add(item);
        }
      }
      controller.postList.value = list02;
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              if ((widget.dataType == 1 ||
                      widget.dataType == 2 ||
                      widget.dataType == 3) &&
                  index > 0 &&
                  intervalNum > 0 &&
                  (index + 1) % intervalNum == 0 &&
                  ads.isNotEmpty) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommunityCell(model: item),
                    CommunityTextAd(address: AdApiType.TEXT)
                        .marginOnly(left: 10.w, right: 10.w),
                    Divider(
                      color: COLOR.color_f3f5f8,
                      thickness: 5.w,
                      height: 0.w,
                    ).marginOnly(top: 12.w, bottom: 10.w),
                  ],
                );
              }
              return CommunityCell(
                model: item,
              );
            },
          ),
        ),
      ),
    );
  }
}
