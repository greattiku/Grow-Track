import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
import '../../routes/pages_route.dart';
import '../controllers/habit_controller.dart';


class HomePage extends StatelessWidget {
  HomePage({super.key});

  final habitCtrl = Get.find<HabitController>();
  final iconCtrl = Get.find<IconPickerController>();

  Color lighten(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }

  Color darken(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  @override
  Widget build(BuildContext context) {
    return Obx((){
      final habits = habitCtrl.habits.take(2).toList(); // first 2 only

      if (habitCtrl.habits.isEmpty) {
        return const Center(child: Text("No habits yet. Add one!"));
      }
      return ListView.builder(
        itemCount: habits.length,
        itemBuilder: (context, i) {

          final habit = habitCtrl.habits[i];
          final record = habitCtrl.currentRecords[habit.id];
          final progress = record == null
              ? 0.0
              : habitCtrl.progressPercent(record, habit.targetAmount);
          final inputCtrl = habitCtrl.inputTargetAmountCtrl.putIfAbsent(
            habit.id,
                () => TextEditingController(text: (record?.achievedAmount ?? 0).toString()),
          );

          final baseColor = Color(habit.colorValue ?? Colors.grey.shade400.toARGB32());

          // generate shades
          final lighter = lighten(baseColor, 0.2);
          final darker  = darken(baseColor, 0.34);
          // final transparent = baseColor.withValues();
          final midShade = Color.lerp(lighter, darker, 0.1)!;

          return Column(
            children: [
              Container(
                padding: EdgeInsets.all(40),
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30)
                ),
                child: Text('Streaks and Progress charts are displayed here', style:
                Theme.of(context).textTheme.labelLarge?.copyWith(color: Theme.of(context).colorScheme.primary),),
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                decoration: BoxDecoration(
                  color: midShade,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Color(habit.colorValue ?? Colors.grey.shade400.toARGB32()),
                      borderRadius: BorderRadius.circular(8),
                      //border: Border.all(color: Colors.grey)
                    ),
                    child: Icon(
                      IconData(habit.iconCode ?? Icons.flag.codePoint, fontFamily: 'MaterialIcons'),
                      color: darker,
                    ),
                  ),
                  title: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(child: Text(habit.title, style: Theme.of(context).textTheme.labelMedium,)), const SizedBox(width: 10,),
                      Expanded(
                        child: Text(habitCtrl.formatReminderTime(habit.reminderTime,),
                          style: TextStyle(fontSize: 10,color: Colors.black),),
                      ),
                      Expanded(
                        child: IconButton(
                            onPressed: () => Get.toNamed(
                              Routes.habitForm,
                              arguments: {'habitToEdit': habit},
                            ),
                            icon: Icon(Icons.edit, size: 17,)
                        ),
                      )
                      //
                    ],
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("${record?.achievedAmount ?? 0} / ${habit.targetAmount} ${habit.measurement}",
                            style: Theme.of(context).textTheme.bodySmall,),
                          IgnorePointer(
                            child: Checkbox(
                              value: (record?.achievedAmount ?? 0) >= habit.targetAmount,
                              onChanged: (_) {}, // placeholder
                              visualDensity: VisualDensity.compact,
                            ),
                          ),
                        ],
                      ),
                      // Text(
                      //   "${record?.streakCount ?? 0} " "${(record?.streakCount ?? 0) == 1 ? 'day' : 'days'}",),
                      // Text("${record?.points ?? 0} pts"),
                      LinearProgressIndicator(
                        value: progress,
                        color: darker,
                        backgroundColor: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        minHeight: 10,
                      ),const SizedBox(height: 3,),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(Icons.trending_up, size: 12,),
                                Text(
                                  "${record?.streakCount ?? 0} " "${(record?.streakCount ?? 0) == 1 ? 'day' : 'days'}",
                                  style: Theme.of(context).textTheme.bodySmall,),
                              ],
                            ),
                          ),const SizedBox(width: 5,),
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.stars, size: 12,),
                                Text("${record?.points ?? 0} pts", style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),const SizedBox(width: 5,),
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today, size: 12,),
                                Text(habitCtrl.frequency.value.name[0].toUpperCase() + habitCtrl.frequency.value.name.substring(1),
                                    style: Theme.of(context).textTheme.bodySmall)
                              ],
                            ),
                          ),
                        ],
                      ),

                    ],

                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${(progress * 100).round()}%',
                        style: Theme.of(context).textTheme.bodySmall,),const SizedBox(width: 4,),
                      GestureDetector(
                        onTap: record == null
                            ? null
                            : () => habitCtrl.decrementRecord(record, habit.targetAmount),
                        child: Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: darker
                          ),
                          child: Icon(Icons.remove, size: 18, color: Colors.white,),
                        ),
                      ),const SizedBox(width: 4,),
                      SizedBox(
                        width: 55,
                        height: 35,
                        child: TextField(
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                          controller: TextEditingController(
                            text: inputCtrl.text = (record?.achievedAmount ?? 0).toString(),
                          ),
                          keyboardType: TextInputType.number,
                          onSubmitted: (val) async{
                            final parsed = int.tryParse(val) ?? 0;
                            if (record != null) {
                              habitCtrl.setRecordAmount(record, parsed, habit.targetAmount);
                              //await habitCtrl.finalizeRecord(record, habit.targetAmount);
                            }
                          },
                        ),
                      ),const SizedBox(width: 4,),
                      GestureDetector(
                        onTap: record == null
                            ? null
                            : () => habitCtrl.incrementRecord(record, habit.targetAmount),
                        child: Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: darker
                          ),
                          child: Icon(Icons.add, size: 18, color: Colors.white,),
                        ),
                      ),const SizedBox(width: 4,),
                      // Checkbox(
                      //   value: record?.achieved ?? false,
                      //   onChanged: (val) async {
                      //     if (record != null) {
                      //       habitCtrl.setRecordAmount(
                      //           record,
                      //           val == true ? habit.targetAmount : 0,
                      //           habit.targetAmount);
                      //       await habitCtrl.finalizeRecord(record, habit.targetAmount);
                      //     }
                      //   },
                      // ),


                      IconButton(
                          onPressed: ()async{
                            await habitCtrl.deleteHabit(habit.id);
                          },
                          icon: Icon(Icons.delete, color: Theme.of(context).colorScheme.error,)
                      ),

                    ],
                  ),
                ),
              ),
            ],
          );
        },
      );}
    );

  }
}
