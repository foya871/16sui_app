import 'package:years_old_16/utils/enum.dart';
import 'package:get/get.dart';

mixin ShiPinSortLayoutController {
  final layout = VideoLayout.small.obs;

  void toggleLayout() => layout.value == VideoLayout.big
      ? layout.value = VideoLayout.small
      : layout.value = VideoLayout.big;
}
