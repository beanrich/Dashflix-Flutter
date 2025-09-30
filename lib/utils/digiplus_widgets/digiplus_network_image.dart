import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class DigiplusNetworkImage extends StatelessWidget {
  final String imageUrl;
  final String placeholder;
  final Widget? placeholderWidget;
  final BoxFit fit;

  const DigiplusNetworkImage(
    this.imageUrl, {
    super.key,
    this.placeholder = 'assets/images/utils/placeholder_vertical_small.png',
    this.placeholderWidget,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      placeholder: (context, url) {
        return placeholderWidget ?? Image.asset(placeholder, fit: fit);
      },
      errorWidget: (context, url, error) {
        return placeholderWidget ?? Image.asset(placeholder, fit: fit);
      },
      fit: BoxFit.cover,
    );
  }
}
