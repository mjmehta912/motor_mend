import 'dart:io';

import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class AppImage {
  /// Network Image
  static Widget network({
    required String? url,
    BorderRadius? radius,
    BoxFit? fit,
    double? height,
    double? width,
  }) {
    if (url == '' || url == null) {
      // return asset(
      //   path: AppAssets.defaultProfile,
      //   height: height,
      //   width: width,
      //   fit: fit,
      // );
      return Container();
    }
    return shapeImage(
      radius: radius,
      image: Image.network(
        url,
        height: height,
        width: width,
        fit: fit,
      ),
    );
  }

  /// File Image
  static Widget file({
    required String path,
    BorderRadius? radius,
    BoxFit? fit,
    double? height,
    double? width,
  }) {
    return shapeImage(
      radius: radius,
      image: Image.file(
        File(path),
        fit: fit,
        height: height,
        width: width,
      ),
    );
  }

  static Widget asset({
    required String path,
    BorderRadius? radius,
    BoxFit? fit,
    double? height,
    double? width,
    Color? color,
  }) {
    return shapeImage(
      radius: radius,
      image: Image.asset(
        path,
        fit: fit,
        height: height,
        width: width,
        color: color,
      ),
    );
  }

  static Widget shapeImage({
    required BorderRadius? radius,
    required Widget image,
  }) {
    if (radius == null) return image;

    return ClipRRect(
      borderRadius: radius,
      child: image,
    );
  }

  static Widget photoViewNetwork({
    required String url,
  }) {
    return PhotoView(
      imageProvider: NetworkImage(url),
    );
  }
}
