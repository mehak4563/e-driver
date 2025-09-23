import 'dart:ui';

import 'package:edriver_updated/src/core/utils/app_enums.dart';


class InfoCardData {
  final Color color;
  final String title;
  final String image;
  final String value;
  final BookingOption bookingOption;
  final num id;

  InfoCardData({
    required this.color,
    required this.title,
    required this.image,
    required this.value,
    required this.bookingOption,
    required this.id,
  });
}
