import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class RichTextView extends StatefulWidget {
  const RichTextView({
    super.key,
    required this.text, // 输入的文本内容
    this.style, // 普通文本样式
    this.highlightStyle, // 高亮文本样式
    this.regex,
    this.specifyTexts, // 指定文本列表
    this.caseSensitive = false, // 是否区分大小写
    this.textAlign, // 文本对齐方式
    this.onTap, // 点击事件
    this.maxLines, // 最多显示的行数，超出则显示展开/收起
    this.isShowExpand = false, // 是否显示展开/收起按钮
  }) : assert(
          !isShowExpand || (maxLines != null && maxLines > 0),
          '如果 isShowExpand 为 true，则 maxLines 必须大于 0',
        );

  final String text; // 文本内容
  final TextStyle? style; // 普通文本样式
  final TextStyle? highlightStyle; // 高亮文本样式
  final Function(String)? onTap; // 点击事件回调
  final RegExp? regex; // 外部传入的正则表达式
  final bool caseSensitive; // 是否区分大小写
  final TextAlign? textAlign; // 文本对齐方式
  final List<String>? specifyTexts; // 指定文本列表（需要转化为可点击的文本）
  final int? maxLines; // 最多显示的行数，超出则显示展开/收起（null 时默认显示完整）
  final bool isShowExpand; // 是否显示展开/收起按钮

  @override
  State<RichTextView> createState() => _RichTextViewState();
}

class _RichTextViewState extends State<RichTextView> {
  bool _isExpanded = false; // 仅在 isShowExpand = true 时控制展开/收起
  final RegExp _defaultExp = RegExp(
      r'((http|https|ftp)://([\w_-]+(?:\.[\w_-]+)+)([\w.,@?^=%&:/~+#-]*[\w@?^=%&/~+#-])?)|([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})');

  @override
  Widget build(BuildContext context) {
    if (widget.text.isEmpty) {
      return const SizedBox.shrink();
    }

    final List<TextSpan> textSpans = [];
    RegExp exp = widget.regex ?? _defaultExp;
    List<RegExp>? specifyExpList;
    if (widget.specifyTexts != null && widget.specifyTexts!.isNotEmpty) {
      specifyExpList = widget.specifyTexts!
          .map(
            (text) => RegExp(
              RegExp.escape(text),
              caseSensitive: widget.caseSensitive,
            ),
          )
          .toList();
    }

    final List<RegExp> regexList = [
      exp,
      if (specifyExpList != null && specifyExpList.isNotEmpty)
        ...specifyExpList,
    ];

    final combinedRegex = RegExp(
      regexList.map((e) => e.pattern).join('|'),
      caseSensitive: widget.caseSensitive,
    );

    widget.text.splitMapJoin(
      combinedRegex,
      onMatch: (match) {
        textSpans.add(TextSpan(
          text: match.group(0),
          style: widget.highlightStyle ??
              const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              widget.onTap?.call(match.group(0) ?? "");
            },
        ));
        return '';
      },
      onNonMatch: (nonMatch) {
        textSpans.add(TextSpan(
          text: nonMatch,
          style: widget.style,
        ));
        return nonMatch;
      },
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(children: textSpans, style: widget.style),
          maxLines: widget.maxLines,
          textDirection: TextDirection.ltr,
        );
        textPainter.layout(maxWidth: constraints.maxWidth);

        final bool isOverflow =
            widget.maxLines != null && textPainter.didExceedMaxLines;

        // 当 isShowExpand = false 时，显示全部文本，不显示按钮
        final int? effectiveMaxLines =
            widget.isShowExpand && !_isExpanded ? widget.maxLines : null;
        final bool showExpandButton =
            widget.isShowExpand && isOverflow && !_isExpanded;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                children: textSpans,
                style: widget.style,
              ),
              maxLines: effectiveMaxLines,
              overflow: effectiveMaxLines == null
                  ? TextOverflow.clip
                  : TextOverflow.ellipsis,
              textAlign: widget.textAlign ?? TextAlign.start,
            ),
            if (showExpandButton)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    _isExpanded ? "收起" : "展开",
                    style: widget.highlightStyle ??
                        const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
