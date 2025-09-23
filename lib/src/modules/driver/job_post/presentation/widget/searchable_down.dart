import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:flutter/material.dart';

class EditableDropdown extends StatefulWidget {
  final List<String> items;
  final String hintText;
  final String entryHint;
  final String? value;
  final Function(String?)? onChanged;
  final Function(String)? onCustomEntry;
  final TextEditingController? controller;
  final TextCapitalization? textCapitalization;
  final String? Function(int?)? validator;

  const EditableDropdown({
    super.key,
    required this.items,
    required this.hintText,
    required this.entryHint,
    this.value,
    this.controller,
    this.onChanged,
    this.onCustomEntry,
    this.textCapitalization,
    this.validator,
  });

  @override
  State<EditableDropdown> createState() => _EditableDropdownState();
}

class _EditableDropdownState extends State<EditableDropdown> {
  late TextEditingController _controller;
  List<String> _dropdownItems = [];
  List<String> _filteredItems = [];
  bool _isDropdownOpen = false;
  final FocusNode _focusNode = FocusNode();
  bool _isControllerInitialized = false;

  @override
  void initState() {
    super.initState();
    _dropdownItems = List.from(widget.items);
    _filteredItems = List.from(widget.items);

    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = TextEditingController(text: widget.value ?? "");
      _isControllerInitialized = true;
    }

    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        setState(() => _isDropdownOpen = true);
      }
    });
  }

  @override
  void dispose() {
    if (_isControllerInitialized) {
      _controller.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged(String value) {
    setState(() {
      _isDropdownOpen = true;
      _filteredItems = value.isEmpty
          ? _dropdownItems
          : _dropdownItems
              .where((item) => item.toLowerCase().contains(value.toLowerCase()))
              .toList();
    });
  }

  void _onItemSelected(String value) {
    setState(() {
      _controller.text = value;
      _isDropdownOpen = false;
      if (!_dropdownItems.contains(value)) {
        _dropdownItems.add(value);
        widget.onCustomEntry?.call(value);
      }
    });
    widget.onChanged?.call(value);
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding:  AppInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.appColor2),
            borderRadius: BorderRadius.circular(14),
            color: Colors.transparent,
          ),
          child: TextField(
            textCapitalization:
                widget.textCapitalization ?? TextCapitalization.none,
            controller: _controller,
            focusNode: _focusNode,
            onChanged: _onTextChanged,
            onSubmitted: _onItemSelected,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: widget.hintText,
              suffixIcon: GestureDetector(
                onTap: () {
                  setState(() => _isDropdownOpen = !_isDropdownOpen);
                  if (_isDropdownOpen) {
                    _focusNode.requestFocus();
                  }
                },
                child: const Icon(Icons.arrow_drop_down),
              ),
            ),
          ),
        ),
        if (_isDropdownOpen)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lightGrey),
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
            ),
            constraints: const BoxConstraints(maxHeight: 200),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _filteredItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_filteredItems[index]),
                  onTap: () => _onItemSelected(_filteredItems[index]),
                );
              },
            ),
          ),
      ],
    );
  }
}
