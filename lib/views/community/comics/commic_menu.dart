
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comics/comics_book.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';



class ComicMenuPage extends StatefulWidget {
  final ComicsBookModel comicsBook;
  final Function(int, ChapterList)? onChapterSelected;
  final Function(int, ChapterList)? onLikeTapped; // 新增点赞回调接口

  ComicMenuPage({
    required this.comicsBook,
    this.onChapterSelected,
    this.onLikeTapped, // 新增点赞回调参数
  });

  @override
  _ComicMenuPageState createState() => _ComicMenuPageState();
}

class _ComicMenuPageState extends State<ComicMenuPage>
    with TickerProviderStateMixin {
  bool _isAscending = true;

  // 将章节列表按季分组
  List<List<ChapterList>> _groupChaptersBySeason(List<ChapterList> chapters) {
    List<List<ChapterList>> groupedChapters = [];
    List<ChapterList> currentSeason = [];

    for (int i = 0; i < chapters.length; i++) {
      currentSeason.add(chapters[i]);
      if ((i + 1) % 50 == 0 || i == chapters.length - 1) {
        groupedChapters.add(currentSeason);
        currentSeason = [];
      }
    }

    return groupedChapters;
  }

  @override
  Widget build(BuildContext context) {
    List<List<ChapterList>> _chapters = [];
    _chapters.add(widget.comicsBook.chapterList ?? []);
    var tabController = TabController(length: _chapters.length, vsync: this);
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          /*TabBar(
            controller: tabController,
            tabs: List.generate(1, (index) => Tab(text: '目录')),
          ),*/
          Align(
            alignment: Alignment.centerLeft,
            child: TextView(text: widget.comicsBook.comicsTitle??"",fontSize: 18.sp, color: COLOR.black,maxLines: 1,textAlign: TextAlign.left,).marginTop(15.w),
          ).marginHorizontal(11.w),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: _chapters.map((seasonChapters) {
                return Column(children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 11.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            TextView(
                              text: widget.comicsBook.isEnd == true
                                  ? "完结"
                                  : "连载中",
                              fontSize: 12.w,
                              color: COLOR.color_999999,
                            ),
                            // 添加竖线分隔符
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.w),
                              width: 1.w,
                              height: 12.w,
                              color: COLOR.color_999999,
                            ),
                            TextView(
                              text: "本季共${widget.comicsBook.chapterNewNum}个内容",
                              fontSize: 12.w,
                              color: COLOR.color_999999,
                            ),
                            // 添加竖线分隔符
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.w),
                              width: 1.w,
                              height: 12.w,
                              color: COLOR.color_999999,
                            ),
                            TextView(
                                text: "${widget.comicsBook.chapterNewNum}篇正文",
                                fontSize: 12.w,
                                color: COLOR.color_999999),
                            const Spacer(),
                          ],
                        )),
                        AppBgView(
                          width: 60.w,
                          height: 26.w,
                          radius: 25.w,
                          backgroundColor: COLOR.color_E7E7E7,
                          child: Row(
                            children: [
                              10.horizontalSpace,
                              TextView(text: _isAscending ? '正序' : '逆序',fontSize: 12.w,
                                  color: COLOR.color_999999),
                              Icon(Icons.swap_vert, size: 18.w, color: COLOR.color_999999)
                              // IconButton(
                              //   icon: ,Ò
                              //   onPressed: () {
                              //     setState(() {
                              //       _isAscending = !_isAscending;
                              //     });
                              //   },
                              // ),
                            ],
                          ).onTap((){
                              setState(() {
                                    _isAscending = !_isAscending;
                                  });
                          }),
                        )

                      ],
                    ),
                  ),
                  Expanded(
                      child: ListView.builder(
                          itemCount: seasonChapters.length,
                          padding: EdgeInsets.symmetric(
                              horizontal: 11.w),
                          itemBuilder: (context, index) {
                            var itemIndex = index;
                            if (!_isAscending) {
                              itemIndex = seasonChapters.length - index - 1;
                            }
                            final chapter = seasonChapters[itemIndex];
                            return GestureDetector(
                              onTap: () {
                                if (widget.onChapterSelected != null) {
                                  widget.onChapterSelected!(itemIndex, chapter);
                                }
                              },
                              child: Container(
                                margin: EdgeInsets.only(bottom: 10.w), // 控制上下间距
                                child: Row(
                                  children: [
                                    // 头像部分
                                    ImageView(
                                      src: chapter.coverImg ??
                                          "",
                                      width: 136.w,
                                      height: 76.w,
                                      borderRadius: BorderRadius.circular(8.w),
                                    ),
                                    SizedBox(width: 15.w), // 间距
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // 标题部分
                                          TextView(
                                            text: chapter.chapterTitle ?? "",
                                            fontSize: 15.w,
                                            color: COLOR.black,
                                            fontWeight: FontWeight.bold,
                                            maxLines: 1,
                                          ),
                                          20.verticalSpaceFromWidth, // 间距
                                          // 点赞数部分
                                          Row(
                                            children: [
                                              _buildItem(chapter),

                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }))
                ]);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  _buildItem(ChapterList chapter) {
      if (chapter.payType == 1) {
        return ImageView(src: AppImagePath.community_icon_fellow, width: 58.w, height: 17.w, );
      } else if (chapter.payType == 2) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageView(src: AppImagePath.community_gold_icon, width: 15.w, height: 15.w, ),
            5.horizontalSpace,
            TextView(
              text: "${chapter.price}",
              fontSize: 14.w,
              color: COLOR.color_feb71e,
            ),
          ],
        );
      }
      return ImageView(src: AppImagePath.app_default_icon_time_free, width: 58.w, height: 17.w, );
  }
}
