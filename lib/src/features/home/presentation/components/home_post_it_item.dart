import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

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
      // TODO : mettre en place l'animation D&D pour delete
      onVerticalDragStart: (details) {},
      onVerticalDragCancel: () {},
      onVerticalDragEnd: (details) {},
      child: Container(
        height: 100,
        width: 110,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        color: AppColors.budget,
        child: Center(
            child: Text(
          postIt.text,
          textAlign: TextAlign.center,
        )),
      ),
    );
  }
}

class HomeBigPostItItem extends StatefulWidget {
  const HomeBigPostItItem({
    super.key,
    this.postIt,
    this.isNew = false,
  });

  final PostIt? postIt;
  final bool isNew;

  @override
  State<HomeBigPostItItem> createState() => _HomeBigPostItItemState();
}

class _HomeBigPostItItemState extends State<HomeBigPostItItem> {
  final textController = TextEditingController();

  @override
  void initState() {
    if (!widget.isNew && widget.postIt != null) {
      textController.text = widget.postIt!.text;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                  if (!widget.isNew)
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.delete_rounded),
                    )
                  else
                    Container(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.check_rounded),
                  ),
                ],
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Center(
                  child: TextField(
                    controller: textController,
                    textAlign: TextAlign.center,
                    minLines: 5,
                    maxLines: 8,
                    autofocus: widget.isNew,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                    ),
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
