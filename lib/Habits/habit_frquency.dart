/// === ENUMS ===
enum HabitFrequency { daily, weekly, custom }

HabitFrequency habitFrequencyFromString(String value) {
  switch (value.toLowerCase()) {
    case "daily":
      return HabitFrequency.daily;
    case "weekly":
      return HabitFrequency.weekly;
    default:
      return HabitFrequency.custom;
  }
}

String habitFrequencyToString(HabitFrequency freq) {
  return freq.toString().split('.').last;
}
