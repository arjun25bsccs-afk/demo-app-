import 'package:material_ui/material_ui.dart';

import '../widgets/widgets.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppTopBar(title: 'History'),
      body: Center(child: Text('No saved calculations')),
    );
  }
}
