import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DocTick());
}

class DocTick extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false);
  }
}
