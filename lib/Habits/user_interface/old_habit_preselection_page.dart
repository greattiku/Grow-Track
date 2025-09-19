import 'package:flutter/material.dart';
import 'package:smart_habit_tracker/Habits/models/habit_preselection.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/widgets/habit_preselection_card.dart';
import '../../routes/pages_route.dart';
import '../controllers/habit_controller.dart';
import '../controllers/habit_preselection_controller.dart';

class HabitPreselectionPageOld extends StatelessWidget {
  HabitPreselectionPageOld({super.key});

  // Using the predefined habit options from the model
  List<HabitPreselectionOption> get habitOptions => HabitPreselectionOptions.predefined;

  // Track selected index
  //final RxInt selectedIndex = (-1).obs; // ✅ -1 means none selected
  // Track selected index

  final selectedIndex = Rxn<int>();

  void _navigateToHabitForm(String? preFilledTitle) {
    final habitCtrl = Get.find<HabitController>();

    // Clear form first
    // habitCtrl.clearForm();

    // ONLY pre-fill title if provided - do this immediately
    if (preFilledTitle != null) {
      // Use a short delay to ensure the form is ready
      WidgetsBinding.instance.addPostFrameCallback((_) {
        habitCtrl.titleCtrl.text = preFilledTitle;
      });
    }

    // Navigate using named route with arguments
    Get.offAllNamed(
      Routes.habitForm, // Your actual habit form route name
      arguments: {
        'fromHabitSelection': true,
        'preFilledTitle': preFilledTitle
      },
    );
  }

  void _skipToHome() {
    // Navigate back to home/main pages using GetX navigation
    // This will go to your main pages route (adjust route name as needed)
    Get.offAllNamed(Routes.pages); // or Get.offAllNamed(Routes.pages);
    // Alternative: Get.until((route) => Get.currentRoute == Routes.pages);
  }

  @override
  Widget build(BuildContext context) {

    final ctrl = Get.put(HabitPreselectionController());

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
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold
                )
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
            Text('Choose the first habit you want to build',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary
              ),),
            const SizedBox(height: 30),
            Expanded(
                child: Obx((){
                  return GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.85,
                        crossAxisSpacing: 18,
                        mainAxisSpacing: 18,
                      ),
                      itemCount: habitOptions.length,
                      itemBuilder: (context, index){
                        final habit = habitOptions[index];
                        final isSelected = ctrl.selectedIndex.value == index;
                        //final isSelected = selectedIndex.value == index;
                        return HabitPreselectionCard(
                            habit: habit,
                            isSelected: isSelected,
                            onTap: (){
                              selectedIndex.value = index;
                            }
                          //onTap: () => _navigateToHabitForm(habit.title),
                        );
                      }
                  );
                })
            )
          ],
        ),
      ),

      floatingActionButton: Obx(() {
        return FloatingActionButton(
          onPressed: ctrl.selectedIndex.value != null
              ? () {
            final selectedHabit =
            habitOptions[ctrl.selectedIndex.value!];
            _navigateToHabitForm(selectedHabit.title);
          }
              : null,
          backgroundColor: ctrl.selectedIndex.value != null
              ? const Color(0xFF4285F4)
              : Colors.grey,
          child: const Icon(Icons.arrow_forward, color: Colors.white),
        );
      }),
    );
  }

//     floatingActionButton: FloatingActionButton(
//       onPressed: () => _navigateToHabitForm(null),
//       backgroundColor: const Color(0xFF4285F4),
//       child: const Icon(Icons.add, color: Colors.white),
// )

}

