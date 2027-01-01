import 'package:flutter/material.dart';
import 'package:ghost_mark/features/editor/application/document_notifier.dart';
import 'package:ghost_mark/features/preview/presentation/navigable_markdown.dart';
import 'package:ghost_mark/features/settings/remote_images.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PreviewScreen extends ConsumerWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final document = ref.watch(documentNotifierProvider);
    final loadRemoteImages =
        ref.watch(remoteImagesProvider).valueOrNull ?? false;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2.0),
              ),
              child: NavigableMarkdown(
                data: document.value?.content ?? '',
                loadRemoteImages: loadRemoteImages,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
