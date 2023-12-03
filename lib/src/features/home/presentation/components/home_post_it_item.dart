import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class HomePostItItem extends StatelessWidget {
  const HomePostItItem({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showDialog(
        context: context,
        builder: (context) => HomeBigPostItItem(text: text),
      ),
      child: Container(
        height: 100,
        width: 110,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        color: AppColors.budget,
        child: Center(
            child: Text(
          text,
          textAlign: TextAlign.center,
        )),
      ),
    );
  }
}

class HomeBigPostItItem extends StatefulWidget {
  const HomeBigPostItItem({super.key, required this.text, this.isNew = false});

  final String text;
  final bool isNew;

  @override
  State<HomeBigPostItItem> createState() => _HomeBigPostItItemState();
}

class _HomeBigPostItItemState extends State<HomeBigPostItItem> {
  final textController = TextEditingController();

  @override
  void initState() {
    textController.text = widget.text;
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
                  child:
                      widget.isNew ? Container() : Text("Signature".hardcoded),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
