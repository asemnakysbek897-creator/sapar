import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/favorites/favorites_cubit.dart';
import '../utils/service_locator.dart';
import '../utils/l10n.dart';

/// Сердечко «В избранное». При нажатии подпрыгивает и краснеет.
class FavoriteButton extends StatelessWidget {
  final String placeId;
  final bool onImage; // на фото — белый кружок под сердечком

  const FavoriteButton({super.key, required this.placeId, this.onImage = true});

  @override
  Widget build(BuildContext context) {
    final cubit = sl<FavoritesCubit>();
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      bloc: cubit,
      buildWhen: (a, b) => a.contains(placeId) != b.contains(placeId),
      builder: (context, state) {
        final liked = state.contains(placeId);
        final icon = TweenAnimationBuilder<double>(
          key: ValueKey(liked),
          tween: Tween(begin: liked ? 0.6 : 1.0, end: 1),
          duration: const Duration(milliseconds: 450),
          curve: Curves.elasticOut,
          builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
          child: Icon(
            liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: liked ? Colors.redAccent : (onImage ? Colors.black54 : null),
          ),
        );
        return Material(
          color: onImage ? Colors.white.withValues(alpha: 0.9) : Colors.transparent,
          shape: const CircleBorder(),
          child: IconButton(
            tooltip: liked ? context.l10n.removeFavorite : context.l10n.addFavorite,
            onPressed: () {
              cubit.toggle(placeId);
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                duration: const Duration(seconds: 1),
                content: Text(liked ? context.l10n.removedFavorite : context.l10n.addedFavorite),
              ));
            },
            icon: icon,
          ),
        );
      },
    );
  }
}
