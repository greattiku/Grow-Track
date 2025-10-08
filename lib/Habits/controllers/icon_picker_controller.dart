import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IconPickerController extends GetxController {
  /// List of icons with labels (for search)
  final allIcons = <Map<String, dynamic>>[
    {"icon": Icons.sports_basketball, "name": "basketball"},
    {"icon": Icons.cake, "name": "cake"},
    {"icon": Icons.pets, "name": "pets"},
    {"icon": Icons.directions_run, "name": "run"},
    {"icon": Icons.book, "name": "book"},
    {"icon": Icons.school, "name": "school"},
    {"icon": Icons.music_note, "name": "music"},
    {"icon": Icons.self_improvement, "name": "meditation"},
    {"icon": Icons.work, "name": "work"},
    {"icon": Icons.local_drink, "name": "drink"},
    {"icon": Icons.fitness_center, "name": "fitness"},
    {"icon": Icons.star, "name": "star"},
    {"icon": Icons.favorite, "name": "love"},
    {"icon": Icons.nightlight, "name": "sleep"},
    {"icon": Icons.shopping_cart, "name": "shopping"},
    {"icon": Icons.alarm, "name": "alarm"},
    {"icon": Icons.brush, "name": "painting"},
    {"icon": Icons.code, "name": "coding"},
    {"icon": Icons.computer, "name": "computer"},
    {"icon": Icons.phone_android, "name": "phone"},
    {"icon": Icons.headset, "name": "headset"},
    {"icon": Icons.hiking, "name": "hiking"},
    {"icon": Icons.spa, "name": "spa"},
    {"icon": Icons.kitchen, "name": "cooking"},
    {"icon": Icons.cleaning_services, "name": "cleaning"},
    {"icon": Icons.directions_bike, "name": "cycling"},
    {"icon": Icons.flight, "name": "travel"},
    {"icon": Icons.gavel, "name": "law"},
    {"icon": Icons.handyman, "name": "diy"},
    {"icon": Icons.lightbulb, "name": "idea"},
    {"icon": Icons.map, "name": "map"},
    {"icon": Icons.movie, "name": "movie"},
    {"icon": Icons.palette, "name": "art"},
    {"icon": Icons.photo_camera, "name": "photography"},
    {"icon": Icons.science, "name": "science"},
    {"icon": Icons.security, "name": "security"},
    {"icon": Icons.volunteer_activism, "name": "volunteer"},
    {"icon": Icons.wine_bar, "name": "wine"},
    {"icon": Icons.eco, "name": "eco"},
    {"icon": Icons.surfing, "name": "surfing"},
    {"icon": Icons.pool, "name": "swimming"},
    {"icon": Icons.park, "name": "park"},
    {"icon": Icons.local_florist, "name": "gardening"},
    {"icon": Icons.local_library, "name": "library"},
    {"icon": Icons.local_hospital, "name": "health"},
    {"icon": Icons.fastfood, "name": "fastfood"},
    {"icon": Icons.emoji_events, "name": "goal"},
    {"icon": Icons.group, "name": "friends"},
  ];

  /// Icon colors map
  final iconColors = {
    Icons.calendar_today.obs: Colors.redAccent,
    Icons.sports_basketball: Colors.orange,
    Icons.cake: Colors.pink,
    Icons.pets: Colors.brown,
    Icons.directions_run: Colors.green,
    Icons.book: Colors.indigo,
    Icons.school: Colors.yellow,
    Icons.music_note: Colors.purple,
    Icons.self_improvement: Colors.teal,
    Icons.work: Colors.blueGrey,
    Icons.local_drink: Colors.lightBlue,
    Icons.fitness_center: Colors.deepOrange,
    Icons.star: Colors.amber,
    Icons.favorite: Colors.brown,
    Icons.nightlight: Colors.deepPurple,
    Icons.shopping_cart: Colors.greenAccent,
    Icons.alarm: Colors.deepPurpleAccent,
    Icons.brush: Colors.blueAccent,
    Icons.code: Colors.deepPurple,
    Icons.computer: Colors.cyan,
    Icons.phone_android: Colors.blueGrey,
    Icons.headset: Colors.deepOrange,
    Icons.hiking: Colors.green,
    Icons.spa: Colors.pinkAccent,
    Icons.kitchen: Colors.brown,
    Icons.cleaning_services: Colors.blue,
    Icons.directions_bike: Colors.orangeAccent,
    Icons.flight: Colors.lightBlueAccent,
    Icons.gavel: Colors.grey,
    Icons.handyman: Colors.deepOrange,
    Icons.lightbulb: Colors.yellow,
    Icons.map: Colors.green,
    Icons.movie: Colors.redAccent,
    Icons.palette: Colors.deepPurple,
    Icons.photo_camera: Colors.blueGrey,
    Icons.science: Colors.lightGreen,
    Icons.security: Colors.blueGrey,
    Icons.volunteer_activism: Colors.red,
    Icons.wine_bar: Colors.purpleAccent,
    Icons.eco: Colors.green,
    Icons.surfing: Colors.lightBlue,
    Icons.pool: Colors.cyan,
    Icons.park: Colors.greenAccent,
    Icons.local_florist: Colors.pink,
    Icons.local_library: Colors.indigo,
    Icons.local_hospital: Colors.redAccent,
    Icons.fastfood: Colors.deepOrange,
    Icons.emoji_events: Colors.amber,
    Icons.group: Colors.blueAccent,
  };
  /// Selected icon (used in habit form)
  var selectedIcon = Icons.calendar_today.obs;

  /// Temporary selected icon inside modal
  var tempSelectedIcon = Rxn<IconData>();

  /// Search query for filtering icons
  var searchQuery = ''.obs;

  /// Get filtered icons by search
  List<Map<String, dynamic>> get filteredIcons {
    if (searchQuery.value.isEmpty) return allIcons;
    return allIcons
        .where((item) => item["name"]
        .toString()
        .toLowerCase()
        .contains(searchQuery.value.toLowerCase()))
        .toList();
  }

  /// Get icon color (default grey if not mapped)
  Color getIconColor(IconData icon) => iconColors[icon] ?? Colors.redAccent;

  /// Confirm selection in modal
  void confirmSelection() {
    if (tempSelectedIcon.value != null) {
      selectedIcon.value = tempSelectedIcon.value!;
    }
    tempSelectedIcon.value = null; // reset
  }

  /// Cancel selection in modal
  void cancelSelection() {
    tempSelectedIcon.value = null;
  }
}