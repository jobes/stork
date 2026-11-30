import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/style_helper.dart';
import '../../../../core/services/style_service.dart';
import '../../../settings/presentation/providers/settings_provider.dart';

/// The area picker needs only the base map, without flight overlay providers.
final offlineMapStyleProvider = FutureProvider.autoDispose<String>((ref) async {
  final fontSize = await ref.watch(
    appSettingsProvider.selectAsync((settings) => settings.mapFontSize),
  );
  final json = await StyleService.loadStyle(fontSize: fontSize * 1.5);
  final style = jsonDecode(json) as Map<String, dynamic>;
  StyleHelper.keepBaseMapOnly(style);
  return jsonEncode(style);
});
