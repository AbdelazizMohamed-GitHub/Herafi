import 'dart:typed_data';

import 'package:elBalad_app/core/app/utils/app_functions.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  SupabaseService({required this.supabase});
  final SupabaseClient supabase;

  Future<String?> uploadImage({
    required Uint8List fileBytes,
    required String fileExtension, // مثلا: 'jpg' أو 'png'
  }) async {
    try {
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}.$fileExtension';

      final response = await supabase.storage
          .from('users')
          .uploadBinary(
            fileName,
            fileBytes,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      if (response.isEmpty) {
        throw Exception('Upload failed');
      }

      return supabase.storage.from('users').getPublicUrl(fileName);
    } catch (e) {
      throw Exception('Error uploading image: $e');
    }
  }

  Future<void> deleteImageByUrl(String url) async {
    if (!url.contains('/storage/v1/object/')) return;
    const bucket = 'users';

    final path = AppFunctions.extractStoragePath(url, bucket: bucket);
    if (path == null) {
      throw ArgumentError.value(url, 'url', 'Invalid Supabase image URL');
    }

    final removed = await supabase.storage.from(bucket).remove([path]);
    if (removed.isEmpty) {
      throw StateError('Supabase did not delete an image at "$path".');
    }
  }
}
