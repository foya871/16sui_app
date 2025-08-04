/*
 * @Author: wdz
 * @Date: 2025-06-27 09:15:07
 * @LastEditTime: 2025-06-27 15:11:17
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/http/api/api_video_comment.dart
 */
part of 'api.dart';

extension ApiVideoComment on _Api {
  ///点赞视频评论
  Future<bool> likeVideoComment(
      {required bool toLike, required int commentId}) async {
    try {
      await httpInstance.post(
        url: toLike ? 'video/comment/saveLike' : 'video/comment/unLike',
        body: {"commentId": commentId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取视频评论列表
  Future<List<CommentModel>> fetchVideoCommentsByVideoId({
    required int videoId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final result = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          "page": page,
          "pageSize": pageSize,
          'videoId': videoId,
        },
        complete: CommentModel.fromJson,
      );
      return result ?? [];
    } catch (_) {
      return [];
    }
  }

  ///添加评论
  Future<CommentModel?> addVideoComment({
    required int videoId,
    String? content,
    int? topId,
    int? parentId,
    // List<String>? img,
    String? img,
  }) async {
    try {
      final result = await httpInstance.post(
          url: 'video/saveComment',
          body: {
            'videoId': videoId,
            "content": content,
            "topId": topId,
            "parentId": topId,
            'img': img,
          },
          complete: CommentModel.fromJson);
      return result;
    } catch (_) {
      return null;
    }
  }
}
