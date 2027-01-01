import 'package:flutter/material.dart';
import 'package:ghost_mark/features/settings/remote_images.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = ref.watch(remoteImagesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          children: [
            SwitchListTile(
              title: const Text('Load remote images'),
              subtitle: Text(images.hasError
                  ? 'Could not save or read this setting. Please try again.'
                  : 'Show web images automatically in View. Image hosts can see your IP address.'),
              value: images.valueOrNull ?? false,
              onChanged: images.isLoading
                  ? null
                  : ref.read(remoteImagesProvider.notifier).setEnabled,
            ),
          ],
        ),
      ),
    );
  }
}
