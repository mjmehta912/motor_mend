// ignore_for_file: lines_longer_than_80_chars

import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/search/domain/models/company_model.dart';
import 'package:auto_parts/src/features/search/presentation/providers/companies_provider.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SelectCompanySheet extends HookConsumerWidget {
  const SelectCompanySheet({
    super.key,
    required this.selectedCompanies,
    required this.onSelectedCompanies,
  });

  final List<Company> selectedCompanies;
  final void Function(List<Company>) onSelectedCompanies;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    useListenable(searchController);

    final companies = ref.watch(companiesProvider).valueOrNull ?? [];
    final selectedLocalCompanies = useState<List<Company>>(selectedCompanies);

    // Move filtered items calculation into the build method
    final filteredItems = companies
        .where(
          (element) => element.name
              .toLowerCase()
              .contains(searchController.text.toLowerCase()),
        )
        .toList();

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        left: 16,
        right: 16,
        top: 16,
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
                    text:
                        '${context.appLocalizations.selectCompany} (${selectedLocalCompanies.value.length})',
                    style: context.textTheme.titleMedium,
                  ),
                ),
              ),
            ],
          ),
          AppSpaces.v16,
          AppTextField(
            controller: searchController,
            prefix: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Icon(Icons.search),
            ),
            hintText: context.appLocalizations.search,
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];

                return Row(
                  children: [
                    Checkbox(
                      value: selectedLocalCompanies.value.contains(item),
                      onChanged: (value) {
                        var newSelectedCompanies =
                            selectedLocalCompanies.value.toList();
                        if (value ?? false) {
                          newSelectedCompanies.add(item);
                        } else {
                          newSelectedCompanies = newSelectedCompanies
                              .where((element) => element != item)
                              .toList();
                        }

                        selectedLocalCompanies.value = newSelectedCompanies;
                        onSelectedCompanies(selectedLocalCompanies.value);
                      },
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          var newSelectedCompanies =
                              selectedLocalCompanies.value.toList();
                          if (newSelectedCompanies.contains(item)) {
                            newSelectedCompanies = newSelectedCompanies
                                .where((element) => element != item)
                                .toList();
                          } else {
                            newSelectedCompanies.add(item);
                          }

                          selectedLocalCompanies.value = newSelectedCompanies;
                          onSelectedCompanies(selectedLocalCompanies.value);
                        },
                        child: AppText(
                          text: item.name,
                          style: context.textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
