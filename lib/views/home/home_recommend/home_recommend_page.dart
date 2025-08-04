import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../utils/extension.dart';
import '../../../utils/widget_utils.dart';
import '../widget/home_horizontal_cell.dart';
import 'home_recommend_logic.dart';

class HomeRecommendPage extends GetView<HomeRecommendLogic> {
  const HomeRecommendPage({super.key});
  Widget _buildBody() => CustomScrollView(
        slivers: [
          Obx(
            () {
              final data = controller.data;
              final dataInited = controller.dataInited;
              return HeightedGridView.sliver(
                crossAxisCount: 2,
                itemCount: data.length,
                itemBuilder: (_, i) => HomeHorizontalCell(
                  model: data[i],
                  width: 168.w,
                ),
                rowSepratorBuilder: (_, i) => 10.verticalSpaceFromWidth,
                noData: dataInited,
              );
            },
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: WidgetUtils.buildAppBar('为你推荐'),
        body: BaseRefreshSimpleWidget(
          controller,
          child: _buildBody().baseMarginHorizontal,
        ),
      );
}
