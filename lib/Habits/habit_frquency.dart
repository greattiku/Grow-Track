/// === ENUMS ===
enum HabitFrequencyOld { daily, weekly, custom }

HabitFrequencyOld habitFrequencyFromString(String value) {
  switch (value.toLowerCase()) {
    case "daily":
      return HabitFrequencyOld.daily;
    case "weekly":
      return HabitFrequencyOld.weekly;
    default:
      return HabitFrequencyOld.custom;
  }
}

String habitFrequencyToString(HabitFrequencyOld freq) {
  return freq.toString().split('.').last;
}
