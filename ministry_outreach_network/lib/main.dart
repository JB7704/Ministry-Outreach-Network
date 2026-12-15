import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:ministry_outreach_network/dataconnect_generated/generated.dart';
import 'package:ministry_outreach_network/firebase_options.dart';
import 'package:ministry_outreach_network/screens/home_screen.dart';
import 'package:ministry_outreach_network/theme/app_theme.dart';
import 'package:ministry_outreach_network/widgets/state_views.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MinistryOutreachApp());
}

class MinistryOutreachApp extends StatelessWidget {
  const MinistryOutreachApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ministry Outreach Network',
      home: const ChurchLoader(),
      theme: ThemeData.light(useMaterial3: true),
    );
  }
}

class ChurchLoader extends StatefulWidget {
  const ChurchLoader({super.key});

  @override
  State<ChurchLoader> createState() => _ChurchLoaderState();
}

class _ChurchLoaderState extends State<ChurchLoader> {
  late Future<List<GetChurchesChurches>> _churches = _load();

  Future<List<GetChurchesChurches>> _load() async {
    final churches = await MinistryConnector.instance.getChurches().execute();
    return churches.data.churches;
  }

  void _retry() => setState(() => _churches = _load());

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<GetChurchesChurches>>(
      future: _churches,
      builder:
          (
            BuildContext context,
            AsyncSnapshot<List<GetChurchesChurches>> snapshot,
          ) {
            if (snapshot.hasError) {
              return Scaffold(
                body: MessageView(
                  icon: Icons.cloud_off_rounded,
                  title: "Couldn't load churches",
                  message:
                      'Check your connection and try again.\n${snapshot.error}',
                  action: FilledButton.icon(
                    onPressed: _retry,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Try again'),
                  ),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Scaffold(
                backgroundColor: AppColors.white,
                body: LoadingWidget(label: 'Loading churches…'),
              );
            }
            return HomeScreen(churchArray: snapshot.data!);
          },
    );
  }
}
