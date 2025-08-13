import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:message/pages/blocked_users_pages.dart';
import 'package:message/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class SettingsPages extends StatelessWidget {
  const SettingsPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Dark Mode Container
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.all(25),
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Dark Mode",
                    style: TextStyle(color: Theme.of(context).colorScheme.primary),
                  ),
                  CupertinoSwitch(
                    value: Provider.of<ThemeProvider>(context).isDarkMode,
                    onChanged: (value) => Provider.of<ThemeProvider>(
                      context,
                      listen: false,
                    ).toggleTheme(),
                  ),
                ],
              ),
            ),

            // Blocked User Container
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.all(25),
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Blocked User",
                    style: TextStyle(color: Theme.of(context).colorScheme.primary),
                  ),
                  IconButton(
                    onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>BlockedUsersPages(),)),icon: Icon(Icons.arrow_forward_rounded,color: Theme.of(context).colorScheme.inverseSurface,),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
