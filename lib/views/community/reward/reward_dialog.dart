import 'package:flutter/material.dart';
import 'package:years_old_16/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/views/community/reward/reward_page.dart';

class RewardDialog extends AbstractBottomSheet {
  RewardDialog({
    required this.model,
  }) : super(isScrolledControlled: true);
  final CommunityModel model;

  @override
  Widget build() {
    return RewardPage(model: model);
  }
}
