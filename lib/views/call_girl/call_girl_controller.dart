import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/meet/meet_filter_criteria_model.dart';
import 'package:years_old_16/model/meet/meet_user_list_model.dart';
import 'package:years_old_16/services/storage_service.dart';

class CallGirlController extends GetxController {
  late final StorageService _storageService;

  int page = 0;
  EasyRefreshController refreshController = EasyRefreshController();

  bool isLoading = false;

  // 筛选状态
  final RxBool isFilterExpanded = false.obs;

  // 楼凤专区筛选
  final Rx<String?> selectedType = Rx<String?>('楼凤专区');
  final List<String> typeOptions = ['楼凤专区', '个人兼职', '高端外围'];

  // 服务名称筛选 - 多选
  final RxList<String> selectedServices = <String>[].obs;
  final RxList<UserTag> serviceOptions = <UserTag>[].obs;

  // 价格筛选 - 动态
  final Rx<String?> selectedPrice = Rx<String?>(null);
  final RxList<PriceRange> priceOptions = <PriceRange>[].obs;

  // 罩杯筛选
  final Rx<String?> selectedCup = Rx<String?>(null);
  final List<String> cupOptions = ['A罩杯', 'B罩杯', 'C罩杯', 'D罩杯', 'E罩杯', 'F罩杯'];

  // 排序方式筛选
  final Rx<String?> selectedSort = Rx<String?>(null);
  final List<String> sortOptions = ['最新上架', '最多解锁', '最多喜欢'];

  // 地区筛选
  final Rx<String?> selectedArea = Rx<String?>(null);

  // 列表数据
  final RxList<MeetUserListModel> userList = <MeetUserListModel>[].obs;

  @override
  void onInit() async {
    super.onInit();
    _storageService = Get.find<StorageService>();

    // 从存储中获取已选择的城市
    final savedCity = _storageService.callGirlSelectedCity;
    if (savedCity != null) {
      selectedArea.value = savedCity;
    }

    await fetchMeetFilterCriteria();
    await fetchGirlList(isRefresh: true);
  }

  Future<void> fetchMeetFilterCriteria() async {
    final result = await Api.fetchMeetFilterCriteria();

    serviceOptions.value = result?.userTags ?? [];
    priceOptions.value = result?.priceRange ?? [];
  }

  Future<void> fetchGirlList({required bool isRefresh}) async {
    isLoading = true;

    String? bust;
    if (selectedCup.value != null) {
      // 后端需要简化值（如'A'）
      bust = selectedCup.value!.replaceAll('罩杯', '');
    }

    // 获取价格范围
    double? startPrice;
    double? endPrice;
    if (selectedPrice.value != null) {
      final selectedPriceRange = priceOptions
          .firstWhereOrNull((range) => range.desc == selectedPrice.value);
      if (selectedPriceRange != null) {
        startPrice = selectedPriceRange.startPrice;
        endPrice = selectedPriceRange.endPrice;
      }
    }

    // 获取类型
    int? meetType;
    if (selectedType.value != null) {
      meetType = typeOptions.indexOf(selectedType.value!) + 1;
    }

    // 获取排序类型
    int? sortType;
    if (selectedSort.value != null) {
      switch (selectedSort.value) {
        case '最新上架':
          sortType = 1;
          break;
        case '最多解锁':
          sortType = 2;
          break;
        case '最多喜欢':
          sortType = 3;
          break;
      }
    }

    // 获取服务标签
    List<String>? serviceTags;
    if (selectedServices.isNotEmpty) {
      serviceTags = selectedServices.toList();
    }

    if (isRefresh) {
      page = 1;
    }

    final result = await Api.fetchMeetUserList(
      bust: bust,
      cityName: selectedArea.value,
      endPrice: endPrice,
      meetType: meetType,
      serviceTags: serviceTags,
      sortType: sortType,
      startPrice: startPrice,
      page: page,
      pageSize: 20,
    );
    page++;

    if (isRefresh) {
      userList.value = result;
    } else {
      userList.addAll(result);
    }
    isLoading = false;
  }

  void toggleFilter() {
    isFilterExpanded.value = !isFilterExpanded.value;
  }

  void selectType(String? type) {
    if (isLoading) {
      return;
    }

    selectedType.value = type;
    refreshController.callRefresh();
  }

  void selectService(String service) {
    if (isLoading) return;
    if (selectedServices.contains(service)) {
      selectedServices.remove(service);
    } else {
      selectedServices.add(service);
    }
    refreshController.callRefresh();
  }

  void selectPrice(String? price) {
    if (isLoading) return;
    selectedPrice.value = price;
    refreshController.callRefresh();
  }

  void selectCup(String? cup) {
    if (isLoading) return;
    selectedCup.value = cup;
    refreshController.callRefresh();
  }

  void selectSort(String? sort) {
    if (isLoading) return;
    selectedSort.value = sort;
    refreshController.callRefresh();
  }

  void selectArea(String? area) {
    if (isLoading) return;
    selectedArea.value = area;

    // 保存选择的城市到存储
    if (area != null) {
      _storageService.setCallGirlSelectedCity(area);
    } else {
      _storageService.clearCallGirlSelectedCity();
    }

    refreshController.callRefresh();
  }

  void clearAllFilters() {
    selectedType.value = null;
    selectedServices.clear();
    selectedPrice.value = null;
    selectedCup.value = null;
    selectedSort.value = null;
    selectedArea.value = null;

    _storageService.clearCallGirlSelectedCity();

    refreshController.callRefresh();
  }
}
