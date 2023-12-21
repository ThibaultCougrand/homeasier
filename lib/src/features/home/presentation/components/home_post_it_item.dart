import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/presentation/controllers/home_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class HomePostItItem extends StatelessWidget {
  const HomePostItItem({super.key, required this.postIt});

  final PostIt postIt;

  @override
  Widget build(BuildContext context) {
    
    return GestureDetector(
      onTap: () => showDialog(
        context: context,
        builder: (context) => HomeBigPostItItem(postIt: postIt),
      ),
      onVerticalDragUpdate: (details) {
        
        if (details.delta.dy > 0) {
        
        }
      },
      onVerticalDragCancel: () {},
      onVerticalDragEnd: (details) {},
      child: Container(
        height: 110,
        width: 110,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        color: AppColors.budget,
        child: Center(
          child: BodyText(
            postIt.text,
            center: true,
            size: 13,
          ),
        ),
      ),
    );
  }
}

class HomeBigPostItItem extends ConsumerStatefulWidget {
  const HomeBigPostItItem({
    super.key,
    this.postIt,
    this.isNew = false,
  });

  final PostIt? postIt;
  final bool isNew;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _HomeBigPostItItemState();
}

class _HomeBigPostItItemState extends ConsumerState<HomeBigPostItItem> {
  final textController = TextEditingController();
  final int _maxLengthPostItContent = 150;

  @override
  void initState() {
    if (!widget.isNew && widget.postIt != null) {
      textController.text = widget.postIt!.text;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      homeControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.home),
    );
    final controller = ref.read(homeControllerProvider.notifier);
    final state = ref.watch(homeControllerProvider);

    return SimpleDialog(
      backgroundColor: Colors.transparent,
      children: [
        Container(
          color: AppColors.budget,
          constraints: const BoxConstraints(maxHeight: 350),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (!widget.isNew && widget.postIt != null)
                    IconButton(
                      onPressed: () {
                        if (!state.isLoading) {
                          controller.deletePostIt(widget.postIt!);
                          if (context.mounted) {
                            Navigator.pop(context);
                          }
                        }
                      },
                      icon: const Icon(Icons.delete_rounded),
                    )
                  else
                    gapH48,
                  if ((widget.isNew && textController.text.isNotEmpty) ||
                      (widget.postIt != null &&
                          widget.postIt!.text != textController.text))
                    IconButton(
                      onPressed: () async {
                        if (widget.isNew && !state.isLoading) {
                          await controller.addPostIt(textController.text);
                          if (context.mounted) {
                            Navigator.pop(context);
                          }
                        } else if (!widget.isNew &&
                            widget.postIt != null &&
                            !state.isLoading) {
                          await controller.updatePostIt(
                              textController.text, widget.postIt!);
                          if (context.mounted) {
                            Navigator.pop(context);
                          }
                        }
                      },
                      icon: const Icon(Icons.check_rounded),
                    )
                  else
                    gapH48,
                ],
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Center(
                  child: TextField(
                    controller: textController,
                    onChanged: (value) {
                      setState(() {});
                    },
                    textAlign: TextAlign.center,
                    minLines: 5,
                    maxLines: 8,
                    autofocus: widget.isNew,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                    ),
                    maxLength: _maxLengthPostItContent,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: !widget.isNew && widget.postIt != null
                      ? Text("Par ".hardcoded + widget.postIt!.author)
                      : Container(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
