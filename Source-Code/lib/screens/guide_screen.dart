import 'package:material_ui/material_ui.dart';

import '../widgets/widgets.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppTopBar(title: 'Water guide'),
      body: Center(child: Text('Harvesting tips')),
    );
  }
}
