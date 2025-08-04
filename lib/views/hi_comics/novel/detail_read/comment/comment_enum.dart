enum CommentType {
  videoLong(1), //长视频评论
  videoShort(2), //短视频评论
  community(3), //社区评论
  comsic(4), //漫画评论
  novel(5), //小说评论
  ;

  final int type;

  const CommentType(this.type);
}
