import 'package:flutter/material.dart';

import 'data_form_tab.dart';
import 'list_data_tab.dart';

class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: const TabBar(
              labelColor: Color(0xFF1565C0),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xFF1565C0),
              indicatorWeight: 3,
              tabs: [
                Tab(icon: Icon(Icons.edit_note_rounded), text: 'Data'),
                Tab(icon: Icon(Icons.table_chart_outlined), text: 'List Data'),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(children: [DataFormTab(), ListDataTab()]),
          ),
        ],
      ),
    );
  }
}
