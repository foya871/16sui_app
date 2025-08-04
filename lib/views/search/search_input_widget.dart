import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/safe_state.dart';
import '../../generate/app_image_path.dart';
import '../../services/app_service.dart';
import '../../utils/color.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../../utils/widget_utils.dart';
import '../home/widget/home_vertical_swiper.dart';

class SearchInputWidgetController {
  _State? _state;
  String? get intputText => _state?._editController.text;
  String? get swiperText => _state?._swiperText;
  final ValueCallback<String>? onInputSubmitted;
  SearchInputWidgetController({this.onInputSubmitted});
}

class SearchInputWidget extends StatefulWidget {
  final SearchInputWidgetController? controller;
  const SearchInputWidget({
    super.key,
    this.controller,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<SearchInputWidget> {
  var _showRealInput = false;
  final _focusNode = FocusNode();
  final _editController = TextEditingController();
  final _hotSearchList = Get.find<AppService>().searchTitles();
  var _swiperIndex = 0;

  String? get _swiperText {
    if (_hotSearchList.isEmpty) return null;
    return _hotSearchList[_swiperIndex];
  }

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    _focusNode.dispose();
    _editController.dispose();
    super.dispose();
  }

  Widget _buildFakeInput() => HomeVerticalSwiper(
        autoPlay: true,
        data: _hotSearchList,
        listener: (i) => _swiperIndex = i,
      ).onTap(
        () {
          setState(() {
            _showRealInput = true;
            _focusNode.requestFocus();
          });
        },
      );

  Widget _buildRealInput() => Row(
        children: [
          Expanded(
            child: WidgetUtils.buildTextField(
              action: TextInputAction.search,
              null,
              30.w,
              14.sp,
              COLOR.color_111316,
              autofocus: false,
              "请输入内容",
              controller: _editController,
              backgroundColor: COLOR.transparent,
              onSubmitted: widget.controller?.onInputSubmitted,
              focusNode: _focusNode,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Image.asset(
              AppImagePath.search_ic_delete,
              width: 15.w,
            ),
          ).onTap(() {
            setState(() {
              _focusNode.unfocus();
              _editController.clear();
              _showRealInput = false;
            });
          }),
        ],
      );

  @override
  Widget build(BuildContext context) => Stack(
        fit: StackFit.expand,
        children: [
          Visibility(
            visible: !_showRealInput,
            child: _buildFakeInput(),
          ),
          Visibility(
            visible: _showRealInput,
            maintainState: true,
            child: _buildRealInput(),
          )
        ],
      );
}
