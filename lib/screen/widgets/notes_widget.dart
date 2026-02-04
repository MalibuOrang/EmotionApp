import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'shadow_container.dart';

class NotesWidget extends StatefulWidget {
  final String title;
  final String hintText;
  final String text;
  final ValueChanged<String>? onChanged;

  const NotesWidget({
    super.key,
    required this.title,
    required this.hintText,
    required this.text,
    this.onChanged,
  });

  @override
  State<NotesWidget> createState() => _NotesWidgetState();
}

class _NotesWidgetState extends State<NotesWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.text);
  }

  @override
  void didUpdateWidget(covariant NotesWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text && _controller.text != widget.text) {
      _controller.text = widget.text;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: sizes.notesTitleBottomSpacing),
        ShadowContainer(
          backgroundColor: colors.background,
          borderRadius: sizes.notesContainerRadius,
          shadowColor: colors.shadow,
          shadowOffset: Offset(
            sizes.subEmotionChipShadowOffsetX,
            sizes.subEmotionChipShadowOffsetY,
          ),
          shadowBlur: sizes.subEmotionChipShadowBlur,
          shadowSpread: sizes.shadowSpreadRadius,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(sizes.notesContainerRadius),
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              minLines: sizes.notesMinLines,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.greyText,
                ),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.all(sizes.notesContentPadding),
              ),
              style: theme.textTheme.bodyLarge?.copyWith(color: colors.text),
              onChanged: widget.onChanged,
            ),
          ),
        ),
        SizedBox(height: sizes.largeSpacing),
      ],
    );
  }
}
