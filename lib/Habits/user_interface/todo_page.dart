import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
import '../controllers/habit_controller.dart';
import '../models/habit_model.dart';
import '../models/habit_log.dart';

class HabitListPage extends StatelessWidget {
  final habitCtrl = Get.find<HabitController>();
  final colorCtrl = Get.find<IconPickerController>();

  HabitListPage({super.key});

  @override
  Widget build(BuildContext context) {
        return Obx((){
          if (habitCtrl.habits.isEmpty) {
            return const Center(child: Text("No habits yet. Add one!"));
          }
          return ListView.builder(
            itemCount: habitCtrl.habits.length,
            itemBuilder: (context, i) {
              final habit = habitCtrl.habits[i];
              final record = habitCtrl.currentRecords[habit.id];
              final progress = record == null
                  ? 0.0
                  : habitCtrl.progressPercent(record, habit.targetAmount);

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(habit.colorValue ?? Colors.blue.toARGB32()),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Icon(
                    IconData(habit.iconCode ?? Icons.flag.codePoint, fontFamily: 'MaterialIcons'),
                    //color: ,
                  ),
                  title: Text(habit.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${record?.achievedAmount ?? 0} / ${habit.targetAmount} ${habit.measurement}"),
                      LinearProgressIndicator(value: progress),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: record == null
                            ? null
                            : () => habitCtrl.decrementRecord(record, habit.targetAmount),
                      ),
                      SizedBox(
                        width: 40,
                        child: TextField(
                          controller: TextEditingController(
                            text: (record?.achievedAmount ?? 0).toString(),
                          ),
                          keyboardType: TextInputType.number,
                          onSubmitted: (val) {
                            final parsed = int.tryParse(val) ?? 0;
                            if (record != null) {
                              habitCtrl.setRecordAmount(record, parsed, habit.targetAmount);
                            }
                          },
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: record == null
                            ? null
                            : () => habitCtrl.incrementRecord(record, habit.targetAmount),
                      ),
                      Checkbox(
                        value: record?.achieved ?? false,
                        onChanged: (val) {
                          if (record != null) {
                            habitCtrl.setRecordAmount(
                                record,
                                val == true ? habit.targetAmount : 0,
                                habit.targetAmount);
                          }
                        },
                      ),
                      IconButton(
                          onPressed: ()async{
                            await habitCtrl.deleteHabit(habit.id);
                          },
                          icon: Icon(Icons.delete, color: Colors.red,)
                      )
                    ],
                  ),
                ),
              );
            },
          );}
        );

  }
}
