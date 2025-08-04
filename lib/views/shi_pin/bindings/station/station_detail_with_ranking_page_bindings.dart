import 'package:get/get.dart';
import 'package:years_old_16/views/shi_pin/controllers/station/station_detail_with_ranking_page_controller.dart';

class StationDetailWithRankingPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StationDetailWithRankdingPageController());
  }
}
