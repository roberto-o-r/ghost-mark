import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final remoteImagesProvider =
    AsyncNotifierProvider<RemoteImages, bool>(RemoteImages.new);

class RemoteImages extends AsyncNotifier<bool> {
  static const preferenceKey = 'ghostmark.preview.load-remote-images';

  @override
  Future<bool> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(preferenceKey) ?? false;
  }

  Future<void> setEnabled(bool enabled) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final prefs = await SharedPreferences.getInstance();
      if (!await prefs.setBool(preferenceKey, enabled)) {
        throw StateError('Could not save remote image preference');
      }
      return enabled;
    });
  }
}
