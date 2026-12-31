import 'package:material_ui/material_ui.dart';

import '../widgets/widgets.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppTopBar(title: 'Rainwater calculator'),
      body: Center(child: Text('Calculator')),
    );
  }
}
