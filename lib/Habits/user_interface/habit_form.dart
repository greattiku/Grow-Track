import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/widgets/color_picker.dart';
import 'package:smart_habit_tracker/Habits/widgets/icon_picker.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
import '../controllers/color_picker_controller.dart';
import '../controllers/habit_controller.dart';
import '../controllers/icon_picker_controller.dart';

class HabitForm extends StatelessWidget {
  const HabitForm({super.key});

  @override
  Widget build(BuildContext context) {

    final habitCtrl = Get.find<HabitController>();
    final iconCtrl = Get.find<IconPickerController>();
    final colorCtrl = Get.find<ColorPickerController>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Get.until((route)=> route.settings.name == '/pages');
            },
            icon: Icon(Icons.arrow_back)
        ),
        title: Text('Add New Habit',),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        child: Form(
          child: ListView(
            children: [
              Text('Habit Title', style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSecondary
              ),),
              SizedBox(height: 5,),
              CustomTextfield(
                controller: habitCtrl.titleCtrl,
                hintText: 'Give a title to your habit',
              ),
              const SizedBox(height: 30,),
              Text('Description', style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSecondary
              ),),
              const SizedBox(height: 5,),
              CustomTextfield(
                controller: habitCtrl.descriptionCtrl,
                hintText: 'Add more details if you want',
              ),
              const SizedBox(height: 30,),
              IconPicker(),
              SizedBox(height: 30,),
              ColorPickerWidget(),
              const SizedBox(height: 30,),
              Text('Frequency', style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSecondary
              ),),
              const SizedBox(height: 8,),
              Text('How often do you want to do this?',style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface)),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
