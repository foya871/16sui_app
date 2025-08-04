import 'package:years_old_16/generate/app_image_path.dart';

class ImageResource {
  //0-普通用户; 1-3天体验卡; 2-周卡; 3-金币周卡; 4-月卡; 7-黄金永久卡; 9-至尊卡; 11-暗网帝王卡; 12-星耀至尊卡
  static final Map<int, String> _vipLevel = {
    8: AppImagePath.community_vip_card01,
    7: AppImagePath.community_vip_card02,
    9: AppImagePath.community_vip_card03,
    3: AppImagePath.community_vip_card04,
    6: AppImagePath.community_vip_card05,
    2: AppImagePath.community_vip_card06,
  };

  static String getVipUPRes(int level) {
    return _vipLevel[level] ?? '';
  }
}
