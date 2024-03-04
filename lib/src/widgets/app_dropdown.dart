import 'package:flutter/material.dart';

class AppDropdown extends StatelessWidget {
  const AppDropdown({
    Key? key,
    //this.height = 48,
    required this.value,
    this.displayError = false,
    required this.items,
    required this.color,
    this.validator,
    required this.onChanged,
  }) : super(key: key);

  //final double height;
  final Object value;
  final bool displayError;
  final List<DropdownMenuItem<Object>>? items;
  final Color color;
  final String? Function(Object?)? validator;
  final void Function(Object?)? onChanged;

  @override
  Widget build(BuildContext context) {
    //final double recalculedHeight = height < 48 ? 48 : height;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: DropdownButtonFormField(
        borderRadius: BorderRadius.circular(20),
        isExpanded: true,
        icon: Icon(Icons.keyboard_arrow_down, color: color),
        //style: GoogleFonts.nunito(color: AppColors.darkBlue, fontSize: 16),
        decoration: InputDecoration(
          constraints: const BoxConstraints(maxHeight: 50, minHeight: 50),
          prefixIcon: const SizedBox(width: 20),
          prefixIconConstraints: const BoxConstraints(maxWidth: 20),
          errorStyle:
              displayError ? null : const TextStyle(height: 0, fontSize: 0),
          border: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(90)),
            borderSide: BorderSide(color: color),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(90)),
            borderSide: BorderSide(color: color),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(90)),
            borderSide: BorderSide(color: color, width: 3),
          ),
          isDense: true,
        ),
        value: value,
        items: items,
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }
}
