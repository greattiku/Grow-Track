import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/models/habit_preselection.dart';
import 'package:smart_habit_tracker/Habits/widgets/habit_preselection_card.dart';
import '../../routes/pages_route.dart';
import '../controllers/habit_controller.dart';

class HabitPreselectionPage extends StatefulWidget {
  const HabitPreselectionPage({super.key});

  @override
  State<HabitPreselectionPage> createState() => _HabitPreselectionPageState();
}

class _HabitPreselectionPageState extends State<HabitPreselectionPage> {
  // Using the predefined habit options from the model
  List<HabitPreselectionOption> get habitOptions =>
      HabitPreselectionOptions.predefined;

  // Track selected index
  int? selectedIndex;

  void _navigateToHabitForm(String? preFilledTitle) {
    final habitCtrl = Get.find<HabitController>();

    if (preFilledTitle != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        habitCtrl.titleCtrl.text = preFilledTitle;
      });
    }

    Get.offAllNamed(
      Routes.habitForm,
      arguments: {
        'fromHabitSelection': true,
        'preFilledTitle': preFilledTitle,
      },
    );
  }

  void _skipToHome() {
    Get.offAllNamed(Routes.pages);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: _skipToHome,
            child: Text(
              'Skip',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose the first habit you want to build',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Theme.of(context).primaryColorDark),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                ),
                itemCount: habitOptions.length,
                itemBuilder: (context, index) {
                  final habit = habitOptions[index];
                  final isSelected = selectedIndex == index;

                  return HabitPreselectionCard(
                    habit: habit,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: selectedIndex != null
            ? () {
          final selectedHabit = habitOptions[selectedIndex!];
          _navigateToHabitForm(selectedHabit.title);
        }
            : null,
        backgroundColor:
        selectedIndex != null ? Theme.of(context).primaryColorDark : Colors.grey,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
