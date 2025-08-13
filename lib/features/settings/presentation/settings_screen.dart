import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _deploySite(BuildContext context) async {
    final response = await http.get(Uri.parse(dotenv.env['SITE_DEPLOY_HOOK_URL']!));
    if (context.mounted) {
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Deploying site...')));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Something went wrong while deploying site')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.construction_outlined),
            title: Text('Build site with changes'),
            onTap: () => _deploySite(context),
          ),
        ],
      ),
    );
  }
}
