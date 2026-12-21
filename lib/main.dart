import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const VitalLinkApp());
}

class VitalLinkApp extends StatelessWidget {
  const VitalLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VitalLink',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('VitalLink'),
        ),
        body: const Center(
          child: Text('VitalLink'),
        ),
      ),
    );
  }
}