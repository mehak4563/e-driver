import 'package:edriver_updated/src/core/utils/app_enums.dart';



extension BookingOptionExtension on BookingOption {
  static const Map<BookingOption, String> _displayNames = {


    BookingOption.hours: 'Hours',

      BookingOption.days: 'Days',


    BookingOption.weeks: 'Weeks',
    BookingOption.months: 'Months',
  };
  String get displayName =>
    _displayNames[this]??'';



}
