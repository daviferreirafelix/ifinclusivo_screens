import 'package:flutter/material.dart';
import 'filter_block.dart';

class FilterBlockGridParams {
  final IconData icon;
  final String label;
  final GestureTapCallback onTap;

  FilterBlockGridParams({required this.icon, required this.label, required this.onTap});
}

class FilterBlockGrid extends StatelessWidget {
  const FilterBlockGrid({super.key, required this.args});
  final List<FilterBlockGridParams> args;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 300,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 201 / 161,
      ),
      itemCount: args.length,
      itemBuilder: (context, index) {
        final arg = args[index];
        return FilterBlock(
          icon: arg.icon,
          label: arg.label,
          onTap: arg.onTap,
        );
      },
    );
  }
}
