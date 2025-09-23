import 'package:flutter/material.dart';

class PrecachingService {
  static Future<void> precacheAssetImage(assetImage, context) async {
    await precacheImage(AssetImage(assetImage), context);
  }

  static Future<void> precacheNetworkImage(networkImage, context) async {
    await precacheImage(NetworkImage(networkImage), context);
  }
}
