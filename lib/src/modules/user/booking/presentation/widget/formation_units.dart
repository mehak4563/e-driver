
String getFormattedUnit(int value, String unit) {
  if (unit == 'Hours') {
    return value > 1 ? 'hours' : 'hour';
  } else if (unit == 'Days') {
    return value > 1 ? 'days' : 'day';
  } else if (unit == 'Weeks') {
    return value > 1 ? 'weeks' : 'week';
  } else if (unit == 'Months') {
    return value > 1 ? 'months' : 'month';
  } else {
    return unit;
  }
}