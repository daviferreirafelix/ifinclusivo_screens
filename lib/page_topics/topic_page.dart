import 'package:flutter/material.dart';
import 'package:untitled/page_topics/widgets/topics_custom_search_bar.dart';

import '../components/filter_block/filter_block_grid.dart';

class TopicPage extends StatelessWidget {
  const TopicPage({super.key});

  @override
  Widget build(BuildContext context) {
    var items = [
      FilterBlockGridParams(label: 'Teste', icon: Icons.storage, onTap: (){print("qualquer ");},),
      FilterBlockGridParams(label: 'Teste', icon: Icons.storage, onTap: (){print("qualquer ");},),
      FilterBlockGridParams(label: 'Teste', icon: Icons.storage, onTap: (){print("qualquer ");},),
      FilterBlockGridParams(label: 'Teste', icon: Icons.storage, onTap: (){print("qualquer ");},),
      FilterBlockGridParams(label: 'Teste', icon: Icons.storage, onTap: (){print("qualquer ");},),
      FilterBlockGridParams(label: 'Teste', icon: Icons.storage, onTap: (){print("qualquer ");},),
    ];

    return Material(
      color: const Color.fromRGBO(242, 242, 242, 1),
      child: Column(
        children: [
          const TopicsCustomSearchBar(),
          Expanded(child: FilterBlockGrid(args: items)),
        ],
      ),
    );
  }
}
