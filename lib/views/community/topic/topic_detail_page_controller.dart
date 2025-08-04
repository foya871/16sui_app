import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';

class TopicDetailPageController extends GetxController {
  var topic = ''.obs;
  var communityTopic = CommunityTopicModel.fromJson({}).obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.parameters.isNotEmpty) {
      topic.value = Get.parameters['topic'] ?? '';
      if (topic.isNotEmpty) {
        getTopicInfo(topic.value);
      }
    }
  }

  void refreshWithNewTopic(String name) {
    topic.value = name;
    getTopicInfo(topic.value);
  }

  Future getTopicInfo(String topic) async {
    final result = await Api.getTopicInfo(
      topic: topic,
    );

    if (result != null) {
      communityTopic.value = result;
    }
  }

  Future subscribe(String id, bool isSubscribe) async {
    final result = await Api.subscribe(
      id: id,
      isSubscribe: isSubscribe,
    );
    if (result) {
      communityTopic.update((data) {
        data?.subscribe = !isSubscribe;
      });
      communityTopic.refresh();
    }
  }
}
