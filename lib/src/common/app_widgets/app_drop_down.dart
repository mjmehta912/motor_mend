// ignore_for_file: library_private_types_in_public_api

import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class AppDropDown<T> extends StatelessWidget {
  const AppDropDown({
    super.key,
    required this.items,
    required this.string,
    required this.onChanged,
    this.selectedItem,
    this.labelText,
    this.hintText,
    this.error = false,
    this.fieldTitle,
    this.isRequired = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    this.validator,
    this.addNewPressed,
    this.prefix,
    this.dropdownTitle,
  });

  final List<T> items;
  final T? selectedItem;
  final String Function(T item) string;
  final void Function(T? value)? onChanged;
  final String? labelText;
  final String? hintText;
  final bool error;
  final String? fieldTitle;
  final bool isRequired;
  final EdgeInsetsGeometry padding;
  final String? Function(T? value)? validator;
  final void Function()? addNewPressed;
  final Widget? prefix;
  final String? dropdownTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (fieldTitle != null) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: AppText(
                  text: fieldTitle!,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              if (isRequired)
                AppText(
                  text: ' *',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.red,
                      ),
                ),
            ],
          ),
          AppSpaces.v8,
        ],
        AppTextField(
          readOnly: true,
          onTap: () => _showBottomSheet(context),
          controller: TextEditingController(
            text: selectedItem != null ? string(selectedItem as T) : '',
          ),
          labelText: labelText,
          hintText: hintText,
          suffix: const Padding(
            padding: EdgeInsets.only(
              right: 8,
            ),
            child: Icon(Icons.arrow_drop_down),
          ),
          prefix: prefix,
        ),
        if (validator != null && error)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: AppText(
              text: validator!(selectedItem) ?? '',
              style: Theme.of(context).inputDecorationTheme.errorStyle,
            ),
          ),
      ],
    );
  }

  void _showBottomSheet(BuildContext context) {
    if (items.isEmpty) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SelectionBottomSheetContent<T>(
          title: dropdownTitle ?? fieldTitle ?? labelText ?? '',
          items: items,
          string: string,
          onChanged: onChanged,
          selectedItem: selectedItem,
          addNewPressed: addNewPressed,
        );
      },
    );
  }
}

class SelectionBottomSheetContent<T> extends StatefulWidget {
  const SelectionBottomSheetContent({
    super.key,
    required this.title,
    required this.items,
    required this.string,
    required this.onChanged,
    this.selectedItem,
    this.addNewPressed,
  });

  final String title;
  final List<T> items;
  final T? selectedItem;
  final String Function(T item) string;
  final void Function(T? value)? onChanged;
  final void Function()? addNewPressed;

  @override
  _SelectionBottomSheetContentState<T> createState() =>
      _SelectionBottomSheetContentState<T>();
}

class _SelectionBottomSheetContentState<T>
    extends State<SelectionBottomSheetContent<T>> {
  late List<T> filteredItems;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredItems = widget.items;
  }

  void _filterItems(String query) {
    setState(() {
      filteredItems = widget.items
          .where(
            (item) =>
                widget.string(item).toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: 16,
        left: 16,
        right: 16,
        top: widget.addNewPressed == null ? 16 : 8,
      ),
      margin: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      constraints: BoxConstraints(maxHeight: context.screenHeight * 0.6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Center(
                  child: AppText(
                    text: widget.title,
                    style: context.textTheme.titleMedium,
                  ),
                ),
              ),
              if (widget.addNewPressed != null)
                IconButton(
                  onPressed: widget.addNewPressed,
                  icon: const Icon(
                    Icons.add,
                  ),
                ),
            ],
          ),
          if (widget.addNewPressed == null) AppSpaces.v16 else AppSpaces.v8,
          AppTextField(
            controller: _searchController,
            prefix: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Icon(Icons.search),
            ),
            hintText: context.appLocalizations.search,
            onChanged: _filterItems,
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return Material(
                  child: ListTile(
                    shape: Border(
                      bottom: BorderSide(
                        color: context.appColors.lightGreyText!,
                      ),
                    ),
                    title: AppText(text: widget.string(item)),
                    selected: item == widget.selectedItem,
                    onTap: () {
                      widget.onChanged?.call(item);
                      Navigator.pop(context);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
