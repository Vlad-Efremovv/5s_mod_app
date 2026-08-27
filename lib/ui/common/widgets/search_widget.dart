import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';


class SearchWidget extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) newValue;
  final List<MaskTextInputFormatter>? inputFormatters;

  /// поисковая строка
  const SearchWidget({
    super.key,
    required this.controller,
    required this.newValue,
    this.inputFormatters,
  });

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          minLines: 1,
          maxLines: 1,
          textAlign: TextAlign.start,
          keyboardType: TextInputType.text,
          controller: widget.controller,
          inputFormatters: widget.inputFormatters,
          decoration: InputDecoration(
            hintText: 'Поиск',
            hintStyle: const TextStyle(
                color: Colors.black54, fontWeight: FontWeight.w400),
            filled: true,
            prefixIcon: const Icon(Icons.search_outlined),
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.transparent, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.transparent, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.transparent, width: 2),
            ),
          ),
          onChanged: (text) => widget.newValue(text),
        ),
      ),
    );
  }
}
