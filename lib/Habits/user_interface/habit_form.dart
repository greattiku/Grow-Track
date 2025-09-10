import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';

class HabitForm extends StatelessWidget {
  const HabitForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Get.back();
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
                controller: TextEditingController(),
                hintText: 'Give a title to your habit',
              )
            ],
          ),
        ),
      ),
    );
  }
}
