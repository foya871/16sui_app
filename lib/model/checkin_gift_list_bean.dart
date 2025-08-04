class CheckinGiftListBean {
  List<CheckinGiftList>? checkinGiftList;
  String? dailyBenefitName;

  CheckinGiftListBean({this.checkinGiftList, this.dailyBenefitName});

  CheckinGiftListBean.fromJson(Map<String, dynamic> json) {
    if (json['checkinGiftList'] != null) {
      checkinGiftList = <CheckinGiftList>[];
      json['checkinGiftList'].forEach((v) {
        checkinGiftList!.add(new CheckinGiftList.fromJson(v));
      });
    }
    dailyBenefitName = json['dailyBenefitName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.checkinGiftList != null) {
      data['checkinGiftList'] =
          this.checkinGiftList!.map((v) => v.toJson()).toList();
    }
    data['dailyBenefitName'] = this.dailyBenefitName;
    return data;
  }
}

class CheckinGiftList {
  String? giftId;
  String? giftName;
  int? giftNum;
  int? type;

  CheckinGiftList({this.giftId, this.giftName, this.giftNum, this.type});

  CheckinGiftList.fromJson(Map<String, dynamic> json) {
    giftId = json['giftId'];
    giftName = json['giftName'];
    giftNum = json['giftNum'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['giftId'] = this.giftId;
    data['giftName'] = this.giftName;
    data['giftNum'] = this.giftNum;
    data['type'] = this.type;
    return data;
  }
}
