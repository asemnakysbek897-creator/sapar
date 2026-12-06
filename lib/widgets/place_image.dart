import 'package:flutter/material.dart';

import '../models/place.dart';
import '../utils/app_theme.dart';
import '../utils/constants.dart';

/// Фото места из интернета. Пока грузится — мягкий фон,
/// если фото нет или нет интернета — градиент с эмодзи категории.
class PlaceImage extends StatelessWidget {
  final Place place;
  final double? height;

  const PlaceImage({super.key, required this.place, this.height});

  @override
  Widget build(BuildContext context) {
    final url = place.imageUrl;
    if (url == null) return _Fallback(place: place, height: height);
    return Image.network(
      url,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      headers: const {'User-Agent': kUserAgent},
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : _Fallback(place: place, height: height, loading: true),
      errorBuilder: (context, error, stack) {
        debugPrint('SAPAR фото не загрузилось: ${place.name}: $error');
        return _Fallback(place: place, height: height);
      },
    );
  }
}

class _Fallback extends StatelessWidget {
  final Place place;
  final double? height;
  final bool loading;

  const _Fallback({required this.place, this.height, this.loading = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.sky, AppColors.skyDark],
        ),
      ),
      alignment: Alignment.center,
      child: loading
          ? const CircularProgressIndicator(color: Colors.white)
          : Text(place.category.emoji, style: const TextStyle(fontSize: 64)),
    );
  }
}
