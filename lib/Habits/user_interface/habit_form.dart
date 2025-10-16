import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/user_interface/progress_page.dart';
import 'package:smart_habit_tracker/Habits/widgets/color_picker.dart';
import 'package:smart_habit_tracker/Habits/widgets/frequency_picker.dart';
import 'package:smart_habit_tracker/Habits/widgets/icon_picker.dart';
import 'package:smart_habit_tracker/Habits/widgets/reminder_time_picker.dart';
import 'package:smart_habit_tracker/Widgets/custom_text_field.dart';
import '../../controllers/theme_controller.dart';
import '../../routes/pages_route.dart';
import '../../utils/colors.dart';
import '../controllers/color_picker_controller.dart';
import '../controllers/habit_controller.dart';
import '../controllers/icon_picker_controller.dart';
import '../models/habit_model.dart';
import '../widgets/date_input_field.dart';

// --- State Management for Collapsible Form ---
class HabitForm extends StatefulWidget {
  const HabitForm({super.key, this.habitToEdit});

  final Habit? habitToEdit;

  HabitForm.fromRoute({super.key}) : habitToEdit = Get.arguments?['habitToEdit'];

  @override
  State<HabitForm> createState() => _HabitFormState();
}

class _HabitFormState extends State<HabitForm> {
  // Local state to manage which field is currently expanded
  String _expandedField = 'title'; // 'title' is open by default
  // NEW: Track fields that have ever been expanded at least once
  final Set<String> _everExpandedFields = {}; // <-- added

  final HabitController habitCtrl = Get.find<HabitController>();
  final IconPickerController iconCtrl = Get.find<IconPickerController>();
  final ColorPickerController colorCtrl = Get.find<ColorPickerController>();
  final ThemeController themeController = Get.find<ThemeController>();

  final IconData _defaultIcon = Icons.calendar_today;
  final Color _defaultColor = Color(0xFFFCD8CD);
  //final HabitFrequency _defaultFrequency = HabitFrequency.daily;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeForm();
      setState(() {});
    });
  }

  void _initializeForm() {
    final bool isEditing = widget.habitToEdit != null;
    if (!isEditing) {
      final args = Get.arguments;
      if (args != null && args['preFilledTitle'] != null) {
        final preFilledTitle = args['preFilledTitle'] as String;
        if (habitCtrl.titleCtrl.text.isEmpty ||
            habitCtrl.titleCtrl.text != preFilledTitle) {
          habitCtrl.titleCtrl.text = preFilledTitle;
        }
      }
    } else {
      habitCtrl.loadHabitForEdit(widget.habitToEdit!);
    }
  }

  // Helper widget to display the icon and color summary in the personalization header
  Widget _buildPersonalizationSummary() {
    final theme = Theme.of(context);
    final bool isEditing = widget.habitToEdit != null;
    final bool isNewHabit = !isEditing;

// Check if the personalization section was ever expanded
    final bool hasPersonalizationEverBeenExpanded = _everExpandedFields.contains('personalization');

// --- ICON & COLOR LOGIC ---
    bool iconSelected;
    bool colorSelected;

    if (isNewHabit) {
      // 🆕 For new habits: only consider selections after expansion
      iconSelected = hasPersonalizationEverBeenExpanded &&
          iconCtrl.selectedIcon.value.codePoint != null;
      colorSelected = hasPersonalizationEverBeenExpanded &&
          colorCtrl.selectedColor.value != null;
    } else {
      // ✏️ For editing: treat existing saved values as already styled
      iconSelected = iconCtrl.selectedIcon.value.codePoint != null;
      colorSelected = colorCtrl.selectedColor.value != null;
    }

    bool isCompleted = iconSelected || colorSelected;

    // final hasPersonalizationEverBeenExpanded = _everExpandedFields.contains('personalization');
    // final theme = Theme.of(context);
    // final bool iconSelected = hasPersonalizationEverBeenExpanded && iconCtrl.selectedIcon.value.codePoint != null;
    // final bool colorSelected = hasPersonalizationEverBeenExpanded && colorCtrl.selectedColor.value != null;
    // final bool isCompleted = iconSelected || colorSelected;

    if (!isCompleted) {
      return Text(
        'Personalization',
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w900
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text: 'Styled with Icon'
        Text(
          'Personalization:',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w900,
          )
        ),
        Row(
          children: [
            Text(
                'Styled with Icon ',
                style: theme.textTheme.bodySmall
            ),
            // Actual Icon
            Icon(
              iconCtrl.selectedIcon.value,
              color: iconCtrl.getIconColor(iconCtrl.selectedIcon.value),
              size: 22,
            ),
            // Text: ' and Color'
            Text(
              ' and Color ',
              style: theme.textTheme.bodySmall
            ),
            // Actual Color Indicator (dot)
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: colorCtrl.selectedColor.value,
                shape: BoxShape.circle,
                border: Border.all(color: colorCtrl.selectedColor.value?? Colors.white, width: 1),
              ),
            ),
          ],
        )
      ],
    );
  }

  // --- Collapsible Field Widget ---
  Widget _CollapsibleHabitField({
    required String fieldKey,
    required String title,
    required String hintText,
    required Widget content,
    String? errorText, // ADDED: Parameter to pass the error text
    bool isRequired = false,
  }) {
    final theme = Theme.of(context);

    final isExpanded = _expandedField == fieldKey;
    final bool isEditing = widget.habitToEdit != null;
    //final bool isFrequencySet = habitCtrl.isFrequencyTouched.value;

    // Determine the status icon and label based on completion/input
    String currentLabel = hintText;
    bool isCompleted = false;

    // Logic to determine status
    if (fieldKey == 'title') {
      currentLabel = habitCtrl.titleCtrl.text.trim().isEmpty ? hintText : habitCtrl.titleCtrl.text;
      isCompleted = habitCtrl.titleCtrl.text.trim().isNotEmpty;
    } else if (fieldKey == 'description') {
      currentLabel = habitCtrl.descriptionCtrl.text.trim().isEmpty ? hintText : 'Description: "${habitCtrl.descriptionCtrl.text}"';
      isCompleted = habitCtrl.descriptionCtrl.text.trim().isNotEmpty;
    } else if (fieldKey == 'personalization') {

      // final bool isNewHabit = !isEditing;
      //
      // // For new habit form
      // final bool iconSelectedNew = habitCtrl.isIconTouched.value;
      // final bool colorSelectedNew = habitCtrl.isColorTouched.value;
      //
      // // For edit mode
      // final bool iconExistsEdit = iconCtrl.selectedIcon.value.codePoint != null;
      // final bool colorExistsEdit = colorCtrl.selectedColor.value != null;
      //
      // bool isCompleted;
      //
      // if (isNewHabit) {
      //   // ✅ New habit: only true when user selects something
      //   isCompleted = iconSelectedNew || colorSelectedNew;
      // } else {
      //   // ✅ Editing habit: true if existing icon/color present
      //   isCompleted = iconExistsEdit || colorExistsEdit;
      // }
      //
      // currentLabel = isCompleted ? 'Styled with Icon and Color' : hintText;

      final bool isNewHabit = !isEditing;

// Track if personalization has ever been expanded
      final bool hasPersonalizationEverBeenExpanded = _everExpandedFields.contains('personalization');

// --- ICON & COLOR LOGIC ---
      bool iconSelected;
      bool colorSelected;

      if (isNewHabit) {
        // 🆕 New habit: only count if user has ever opened the field
        iconSelected = hasPersonalizationEverBeenExpanded &&
            iconCtrl.selectedIcon.value.codePoint != null;
        colorSelected = hasPersonalizationEverBeenExpanded &&
            colorCtrl.selectedColor.value != null;
      } else {
        // ✏️ Editing: personalization already exists if any icon/color is saved
        iconSelected = iconCtrl.selectedIcon.value.codePoint != null;
        colorSelected = colorCtrl.selectedColor.value != null;
      }

      isCompleted = iconSelected || colorSelected;

      currentLabel = isCompleted ? 'Styled' : hintText;
      // START CHANGE: Grouped icon and color logic. Strict check applied.
      // final hasPersonalizationEverBeenExpanded = _everExpandedFields.contains('personalization');
      // final bool iconSelected = hasPersonalizationEverBeenExpanded && iconCtrl.selectedIcon.value.codePoint != null;
      // final bool colorSelected = hasPersonalizationEverBeenExpanded && colorCtrl.selectedColor.value != null;
      // isCompleted = iconSelected || colorSelected;
      // currentLabel = isCompleted ? 'Styled' : hintText; // Dummy label for non-expanded state


      // The actual complex content (Icon/Color) is handled in the Row construction below

    // } else if (fieldKey == 'icon') {
    //   currentLabel = hintText; // Icon will be displayed directly by the content widget
    //   isCompleted = iconCtrl.selectedIcon.value.codePoint != Icons.flag.codePoint;
    // } else if (fieldKey == 'color') {
    //   currentLabel = hintText; // Color is displayed by the content widget
    //   isCompleted = colorCtrl.selectedColor.value != AppColors.primary;
    } else if (fieldKey == 'frequency') {

      if (isEditing) {
        //Editing existing habit — always show saved frequency
        if (habitCtrl.frequency.value == HabitFrequency.daily) {
          currentLabel = 'Frequency: Repeats Daily';
        } else if (habitCtrl.frequency.value == HabitFrequency.weekly) {
          currentLabel = 'Frequency: Repeats Weekly';
        } else if (habitCtrl.frequency.value == HabitFrequency.monthly) {
          currentLabel = 'Frequency: Repeats Monthly';
        } else {
          currentLabel = hintText; // fallback
        }

        isCompleted = true;
      } else {
        //Creating a new habit — depends on whether user has interacted
        if (habitCtrl.isFrequencyTouched.value == false) {
          currentLabel = hintText;
          isCompleted = false;
        } else {
          if (habitCtrl.frequency.value == HabitFrequency.daily) {
            currentLabel = 'Frequency: Repeats Daily';
          } else if (habitCtrl.frequency.value == HabitFrequency.weekly) {
            currentLabel = 'Frequency: Repeats Weekly';
          } else if (habitCtrl.frequency.value == HabitFrequency.monthly) {
            currentLabel = 'Frequency: Repeats Monthly';
          } else {
            currentLabel = hintText;
          }
          isCompleted = true;
        }
      }

      // currentLabel = habitCtrl.isFrequencyTouched.value == false
      //     ? hintText
      //     : habitCtrl.frequency.value == HabitFrequency.daily
      // ? 'Frequency: Repeats Daily'
      //     : habitCtrl.frequency.value == HabitFrequency.weekly
      // ? 'Frequency: Repeats Weekly'
      //     : 'Frequency: Repeats Monthly';
      // //'Frequency: ${habitCtrl.frequency.value}';
      // isCompleted = habitCtrl.isFrequencyTouched.value;
    } else if (fieldKey == 'goal') {

      if (isEditing && !habitCtrl.trackWithGoal.value) {
        // If editing and goal tracking is disabled, it is considered complete
        // and should show the "simple check-ins" message immediately.
        isCompleted = true;
        currentLabel = 'Goal Tracking: No (use simple check-ins)';
      } else {
        // Existing logic for New Habit or Editing a Habit that has goal tracking enabled
        final hasGoalEverBeenExpanded = _everExpandedFields.contains('goal');

        final bool goalNotTyped =
            habitCtrl.trackWithGoal.value == true
                && habitCtrl.targetCtrl.text.trim().isEmpty
                && habitCtrl.measurementCtrl.text.trim().isEmpty;

        final bool measurementNotTyped = habitCtrl.trackWithGoal.value == true
            && habitCtrl.measurementCtrl.text.trim().isEmpty;

        final bool targetAmountNotTyped = habitCtrl.trackWithGoal.value == true
            && habitCtrl.targetCtrl.text.trim().isEmpty;

        currentLabel = habitCtrl.trackWithGoal.value &&
            habitCtrl.targetCtrl.text.trim().isNotEmpty &&
            habitCtrl.measurementCtrl.text.trim().isNotEmpty
            ? 'Goal Tracking: Yes (${habitCtrl.targetCtrl.text} ${habitCtrl.measurementCtrl.text})'
            : hasGoalEverBeenExpanded && habitCtrl.trackWithGoal.value == false
            ? 'Goal Tracking: No (use simple check-ins)'
            : goalNotTyped? 'Goal Tracking: Goal Fields not filled'
            :measurementNotTyped? 'Measuring unit not filled'
            :targetAmountNotTyped? 'Target amount not filled'
            :hintText;

        isCompleted = (habitCtrl.trackWithGoal.value &&
            habitCtrl.targetCtrl.text.trim().isNotEmpty &&
            habitCtrl.measurementCtrl.text.trim().isNotEmpty)
            || (hasGoalEverBeenExpanded && habitCtrl.trackWithGoal.value == false)
            // If editing and goal tracking is off, we already set isCompleted = true above,
            // but this condition handles the case where goal tracking is ON and fields are filled.
            || (isEditing && !habitCtrl.trackWithGoal.value);
      }


      // final hasGoalEverBeenExpanded = _everExpandedFields.contains('goal');
      // final bool goalNotTyped =
      //     habitCtrl.trackWithGoal.value == true
      //         && habitCtrl.targetCtrl.text.trim().isEmpty
      // && habitCtrl.measurementCtrl.text.trim().isEmpty;
      //
      // final bool measurementNotTyped = habitCtrl.trackWithGoal.value == true
      //     && habitCtrl.measurementCtrl.text.trim().isEmpty;
      //
      // final bool targetAmountNotTyped = habitCtrl.trackWithGoal.value == true
      //     && habitCtrl.targetCtrl.text.trim().isEmpty;
      //
      // currentLabel = habitCtrl.trackWithGoal.value &&
      //     habitCtrl.targetCtrl.text.trim().isNotEmpty &&
      //     habitCtrl.measurementCtrl.text.trim().isNotEmpty
      //     ? 'Goal Tracking: Yes (${habitCtrl.targetCtrl.text} ${habitCtrl.measurementCtrl.text})'
      //     : hasGoalEverBeenExpanded && habitCtrl.trackWithGoal.value == false
      //     ? 'Goal Tracking: No (use simple check-ins)'
      //     : goalNotTyped? 'Goal Tracking: Goal Fields not filled'
      //     :measurementNotTyped? 'Measuring unit not filled'
      //     :targetAmountNotTyped? 'Target amount not filled'
      //     :hintText;
      // isCompleted = (habitCtrl.trackWithGoal.value &&
      //     habitCtrl.targetCtrl.text.trim().isNotEmpty &&
      //     habitCtrl.measurementCtrl.text.trim().isNotEmpty)
      //     || (hasGoalEverBeenExpanded && habitCtrl.trackWithGoal.value == false);
    } else if (fieldKey == 'schedule') {
      // START CHANGE: Grouped start/end date logic
      final bool startDateSet = habitCtrl.enableStartDate.value;
      final bool endDateSet = habitCtrl.enableEndDate.value;
      isCompleted = startDateSet || endDateSet;

      final String startText = habitCtrl.enableStartDate.value
          ? 'Start/End Date: Starts ${habitCtrl.formatFormDate(habitCtrl.startDate.value?? DateTime.now())},'
          : hintText;
      final String endText = habitCtrl.enableEndDate.value
          ? 'Ends ${habitCtrl.formatFormDate(habitCtrl.endDate.value?? DateTime.now())}'
          : '';
      currentLabel = '$startText $endText';

    // } else if (fieldKey == 'start_date') {
    //   currentLabel = habitCtrl.enableStartDate.value
    //       ? 'Starts: ${habitCtrl.startDate.value}'
    //       : hintText;
    //   isCompleted = habitCtrl.enableStartDate.value;
    // } else if (fieldKey == 'end_date') {
    //   currentLabel = habitCtrl.enableEndDate.value
    //       ? 'Ends: ${habitCtrl.endDate.value}'
    //       : hintText;
    //   isCompleted = habitCtrl.enableEndDate.value;
    } else if (fieldKey == 'reminders') {
      // START CHANGE: Grouped reminder time and message logic (message is optional)
      final DateTime? time = habitCtrl.pickedDefault.value ?? habitCtrl.customTime.value;
      final bool reminderEnabled = habitCtrl.enableReminder.value;
      final bool timePicked = time != null; // Time is required if reminders are enabled

      isCompleted = reminderEnabled && timePicked;

      String timeText = reminderEnabled
          ? timePicked ? habitCtrl.formatReminderTime(time) : 'Default Time (8:00AM)'
          : hintText;

      if (habitCtrl.reminderMessageCtrl.text.isNotEmpty) {
        timeText += ' + Message';
      }
      currentLabel = reminderEnabled ? 'Reminds at: $timeText' : hintText;
    }


    // } else if (fieldKey == 'reminder') {
    //   currentLabel = habitCtrl.enableReminder.value
    //       ? 'Reminds at: ${habitCtrl.pickedDefault.value ?? habitCtrl.customTime.value?? habitCtrl.defaultTime??'Custom Time'}'
    //       : hintText;
    //   isCompleted = habitCtrl.enableReminder.value;
    // } else if (fieldKey == 'message') {
    //   currentLabel = habitCtrl.reminderMessageCtrl.text.isEmpty
    //       ? hintText
    //       : 'Message: ${habitCtrl.reminderMessageCtrl.text}';
    //   isCompleted = habitCtrl.reminderMessageCtrl.text.isNotEmpty;
    // }

    // Adjust label for Title to match image: 'Building a habit: "title"'
    if (fieldKey == 'title' && isCompleted) {
      currentLabel = 'Habit Title: "${habitCtrl.titleCtrl.text}"';
    }
    // if(fieldKey == 'description' && isCompleted){
    //   currentLabel = 'Description: "${habitCtrl.descriptionCtrl.text}"';
    // }

    return GestureDetector(
      onTap: () {
        setState(() {
          // NEW: track that this field has ever been expanded
          if (_expandedField != fieldKey) {
            _everExpandedFields.add(fieldKey);
          }

          // Toggle expansion as before
          _expandedField = isExpanded ? 'none' : fieldKey;
          //_expandedField = isExpanded ? 'none' : fieldKey;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              // border: Border(
              //   bottom: BorderSide(
              //     color: isExpanded ? theme.colorScheme.primary : theme.dividerColor.withOpacity(0.5),
              //     width: isExpanded ? 2.0 : 1.0,
              //   ),
              // ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Status Icon
                Icon(
                  isExpanded ? Icons.radio_button_checked_rounded
                      : (isCompleted ? Icons.check_circle_outline_rounded
                      : Icons.radio_button_off),
                  color: isExpanded
                      ? Color(0xFF0D99FF)
                      : (isCompleted
                      ? Color(0xFF14AE5C)
                      : theme.colorScheme.onSurface),
                  size: 24,
                ),
                const SizedBox(width: 12),

                // Main Label (Title or Current Value)
                Expanded(
                child: isExpanded || fieldKey != 'personalization'
                  ?Text(
                    isExpanded ? title : currentLabel,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w900
                      // color: isExpanded
                      //     ? theme.colorScheme.primary
                      //     : (isCompleted
                      //     ? theme.colorScheme.onSurface
                      //     : theme.colorScheme.onSurface.withOpacity(0.7)),
                    ),
                    overflow: TextOverflow.ellipsis,
                  )
                // START CHANGE: Display custom summary widget when not expanded
                    : _buildPersonalizationSummary(),
                ),

                // Edit Icon / Collapse Icon
                Icon(
                  isExpanded ? null : Icons.edit_outlined,
                  color: isExpanded ? theme.colorScheme.primary : theme.colorScheme.onSecondary,
                  size: 20,
                ),
              ],
            ),
          ),
          // Collapsible Content
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: isExpanded ? null : 0.0,
            //constraints: isExpanded ? const BoxConstraints(minHeight: 4.0) : const BoxConstraints(maxHeight: 0.0),
            padding: EdgeInsets.only(top: isExpanded ? 0.1 : 0.0, bottom: isExpanded ? 15.0 : 0.0),
            child: SingleChildScrollView( // Prevents layout error if content overflows vertically when collapsing
              physics: const NeverScrollableScrollPhysics(),
              child: content,
            ),
          ),
          // ADDED: Error Text display at the bottom of the collapsible widget
          if (errorText != null)
            Padding(
              padding: const EdgeInsets.only(left: 36.0), // Align with the content
              child: Text(
                errorText,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // --- Main Build Method ---
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isEditing = widget.habitToEdit != null;

    final isDarkMode = themeController.isDarkMode.value;
    Color activeThumbColor = theme.primaryColorDark;
    Color activeTrackColor = theme.scaffoldBackgroundColor;
    Color inactiveThumbColor = isDarkMode ? AppColors.whiteTextColor : AppColors.borderLight;
    Color inactiveTrackColor = isDarkMode ? theme.scaffoldBackgroundColor : AppColors.whiteTextColor;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            habitCtrl.clearForm();
            final args = Get.arguments;
            final fromHabitSelection = args != null && args['fromHabitSelection'] == true;

            if (fromHabitSelection) {
              Get.offAllNamed(Routes.pages);
            } else {
              Get.back();
            }
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(isEditing ? 'Update Habit' : 'Add New Habit'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            children: [
              const SizedBox(height: 10),

              // 1. Title
              Obx(() => _CollapsibleHabitField(
                fieldKey: 'title',
                title: 'Habit Title',
                hintText: 'Habit Title (e.g., Drink water)',
                isRequired: true,
                errorText: habitCtrl.titleError.value,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextfield(
                      controller: habitCtrl.titleCtrl,
                      hintText: 'What Habit do you want to build?',
                      onChanged: (value) {
                        if (habitCtrl.titleError.value != null && value.isNotEmpty) {
                          habitCtrl.titleError.value = null;
                        }
                        setState(() {}); // Rebuild to update label
                      },
                    ),
                    // if (habitCtrl.titleError.value != null)
                    //   Padding(
                    //     padding: const EdgeInsets.only(top: 8.0),
                    //     child: Text(
                    //       habitCtrl.titleError.value!,
                    //       style: theme.textTheme.bodyMedium?.copyWith(
                    //         color: theme.colorScheme.error,
                    //       ),
                    //     ),
                    //   ),
                  ],
                ),
              )),

              // 2. Description
              _CollapsibleHabitField(
                fieldKey: 'description',
                title: 'Description',
                hintText: 'Description',
                content: CustomTextfield(
                  controller: habitCtrl.descriptionCtrl,
                  hintText: 'Why is this habit important to you?',
                  onChanged: (value) => setState(() {}), // Rebuild to update label
                ),
              ),

              // 3. Personalization (Icon & Color)
              // START CHANGE: Combined Icon (3) and Color (4) into one field
              _CollapsibleHabitField(
                  fieldKey: 'personalization',
                  title: 'Personalization',
                  hintText: 'Personalization',
                  isRequired: true,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconPicker(controller: iconCtrl),
                      const SizedBox(height: 15),
                      ColorPickerWidget(controller: colorCtrl),
                    ],
                  ),

              ),

              // 4. Frequency
               Obx(()=>
                 _CollapsibleHabitField(
                  fieldKey: 'frequency',
                  title: 'Frequency',
                  hintText: 'Frequency',
                  isRequired: true,
                  errorText: habitCtrl.frequencyError.value,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How often do you want to do this?',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      FrequencyPicker(controller: habitCtrl),
                      // if (habitCtrl.frequencyError.value != null)
                      //   Padding(
                      //     padding: const EdgeInsets.only(top: 8.0),
                      //     child: Text(
                      //       habitCtrl.frequencyError.value!,
                      //       style: theme.textTheme.bodyMedium?.copyWith(
                      //         color: theme.colorScheme.error,
                      //       ),
                      //     ),
                      //   ),
                    ],
                  ),
                               ),
               ),

              // 5. Track with Goal (Goal)
              Obx(()=> _CollapsibleHabitField(
                  fieldKey: 'goal',
                  title: 'Goal Tracking',
                  hintText: 'Default Check-ins or Track with a Goal',
                  errorText: habitCtrl.trackGoalError.value,
                  content: Obx(() {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SwitchListTile(
                          trackOutlineColor: WidgetStateProperty.all(theme.primaryColorDark),
                          activeColor: activeThumbColor,
                          activeTrackColor: activeTrackColor,
                          inactiveTrackColor: inactiveTrackColor,
                          inactiveThumbColor: inactiveThumbColor,
                          contentPadding: EdgeInsets.zero,
                          // title: Text(
                          //   'Enable Goal Tracking',
                          //   style: theme.textTheme.labelLarge?.copyWith(
                          //     color: theme.colorScheme.onSecondary,
                          //   ),
                          // ),
                          subtitle: Text(
                            'Enable to set a measurable goal, or disable to use simple check-in tasks',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          value: habitCtrl.trackWithGoal.value,
                          onChanged: (val) {
                            habitCtrl.trackWithGoal.value = val;
                            if (!val) {
                              //habitCtrl.measurementError.value = null;
                              //habitCtrl.targetError.value = null;
                              habitCtrl.trackGoalError.value = null;
                            }
                            setState(() {});
                          },
                        ),
                        if (habitCtrl.trackWithGoal.value) ...[
                          const SizedBox(height: 15),
                          // Measurement Unit
                          Text(
                            'Measurement Unit (What are you measuring?)',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSecondary,
                            ),
                          ),
                          const SizedBox(height: 5),
                          CustomTextfield(
                            keyboardType: TextInputType.text,
                            controller: habitCtrl.measurementCtrl,
                            hintText: 'e.g., cups, minutes, reps',
                            onChanged: (value) {
                              if (habitCtrl.trackGoalError.value != null && value.isNotEmpty) {
                                habitCtrl.trackGoalError.value = null;
                              }
                              setState(() {});
                            },
                          ),
                          // if (habitCtrl.measurementError.value != null)
                          //   Padding(
                          //     padding: const EdgeInsets.only(top: 8.0),
                          //     child: Text(
                          //       habitCtrl.measurementError.value!,
                          //       style: theme.textTheme.bodyMedium?.copyWith(
                          //         color: theme.colorScheme.error,
                          //       ),
                          //     ),
                          //   ),
                          const SizedBox(height: 20),
                          // Target Amount
                          Text(
                            'Target Amount (How much do you want to do?)',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSecondary,
                            ),
                          ),
                          const SizedBox(height: 5),
                          CustomTextfield(
                            controller: habitCtrl.targetCtrl,
                            keyboardType: TextInputType.number,
                            hintText: 'e.g., 8, 30, 50',
                            onChanged: (value) {
                              if (habitCtrl.trackGoalError.value != null && value.isNotEmpty) {
                                habitCtrl.trackGoalError.value = null;
                              }
                              setState(() {});
                            },
                          ),
                          // if (habitCtrl.targetError.value != null)
                          //   Padding(
                          //     padding: const EdgeInsets.only(top: 8.0),
                          //     child: Text(
                          //       habitCtrl.targetError.value!,
                          //       style: theme.textTheme.bodyMedium?.copyWith(
                          //         color: theme.colorScheme.error,
                          //       ),
                          //     ),
                          //   ),
                        ],
                      ],
                    );
                  }),
                ),
              ),

              // 6. Schedule (Start Date & End Date)
              // START CHANGE: Combined Start Date (7) and End Date (8) into one field
              _CollapsibleHabitField(
                fieldKey: 'schedule',
                title: 'Start/End Date',
                hintText: 'Start/End Date',
                content: Column(
                  children: [
                    // Start Date Section
                    Obx(() {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SwitchListTile(
                            trackOutlineColor: WidgetStateProperty.all(theme.primaryColorDark),
                            activeColor: activeThumbColor,
                            activeTrackColor: activeTrackColor,
                            inactiveTrackColor: inactiveTrackColor,
                            inactiveThumbColor: inactiveThumbColor,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              'Set a Start Day',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                            // subtitle: Text(
                            //   'Set a Start Day',
                            //   style: theme.textTheme.bodyMedium?.copyWith(
                            //     color: theme.colorScheme.onSurface,
                            //   ),
                            // ),
                            value: habitCtrl.enableStartDate.value,
                            onChanged: (val) {
                              habitCtrl.enableStartDate.value = val;
                              if (!val) habitCtrl.startDateError.value = null;
                              setState(() {});
                            },
                          ),
                          if (habitCtrl.enableStartDate.value) ...[
                            // Obx(() {
                            //   return habitCtrl.startDateError.value != null
                            //       ? Text(
                            //     habitCtrl.startDateError.value!,
                            //     style: theme.textTheme.bodyMedium?.copyWith(
                            //       color: theme.colorScheme.error,
                            //     ),
                            //   )
                            //       : const SizedBox();
                            // }),
                            DateInputField(date: habitCtrl.startDate, controler: habitCtrl),
                          ],
                        ],
                      );
                    }),

                    // End Date Section
                    Obx(() {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SwitchListTile(
                            trackOutlineColor: WidgetStateProperty.all(theme.primaryColorDark),
                            activeColor: activeThumbColor,
                            activeTrackColor: activeTrackColor,
                            inactiveTrackColor: inactiveTrackColor,
                            inactiveThumbColor: inactiveThumbColor,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              'Set an End Date',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                            // subtitle: Text(
                            //   'Set an End Date',
                            //   style: theme.textTheme.bodyMedium?.copyWith(
                            //     color: theme.colorScheme.onSurface,
                            //   ),
                            // ),
                            value: habitCtrl.enableEndDate.value,
                            onChanged: (val) {
                              habitCtrl.enableEndDate.value = val;
                              if (!val) habitCtrl.endDateError.value = null;
                              setState(() {});
                            },
                          ),
                          if (habitCtrl.enableEndDate.value) ...[
                            // Obx(() {
                            //   return habitCtrl.endDateError.value != null
                            //       ? Text(
                            //     habitCtrl.endDateError.value!,
                            //     style: theme.textTheme.bodyMedium?.copyWith(
                            //       color: theme.colorScheme.error,
                            //     ),
                            //   )
                            //       : const SizedBox();
                            // }),
                            DateInputField(date: habitCtrl.endDate, controler: habitCtrl),
                          ],
                        ],
                      );
                    }),
                  ],
                ),
              ),
              // 7. Reminders (Time & Message)
              // START CHANGE: Combined Reminder Time (9) and Reminder Message (10) into one field
              _CollapsibleHabitField(
                fieldKey: 'reminders',
                title: 'Reminder',
                hintText: 'Reminder',
                content: Column(
                  children: [
                    // Reminder Time Section
                    Obx(() {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SwitchListTile(
                            trackOutlineColor: WidgetStateProperty.all(theme.primaryColorDark),
                            activeColor: activeThumbColor,
                            activeTrackColor: activeTrackColor,
                            inactiveTrackColor: inactiveTrackColor,
                            inactiveThumbColor: inactiveThumbColor,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              'Set a time to be reminded daily/weekly/monthly',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                            // subtitle: Text(
                            //   'Set a time to be reminded daily/weekly/monthly',
                            //   style: theme.textTheme.bodyMedium?.copyWith(
                            //     color: theme.colorScheme.onSurface,
                            //   ),
                            // ),
                            value: habitCtrl.enableReminder.value,
                            onChanged: (val) {
                              habitCtrl.enableReminder.value = val;
                              if (!val) {
                                habitCtrl.pickedDefault.value = null;
                                habitCtrl.customTime.value = null;
                                //habitCtrl.reminderTimeError.value = null;
                              }
                              setState(() {});
                            },
                          ),
                          if (habitCtrl.enableReminder.value) ...[
                            // Obx(() {
                            //   return habitCtrl.reminderTimeError.value != null
                            //       ? Text(
                            //     habitCtrl.reminderTimeError.value!,
                            //     style: theme.textTheme.bodyMedium?.copyWith(
                            //       color: theme.colorScheme.error,
                            //     ),
                            //   )
                            //       : const SizedBox();
                            // }),
                            ReminderTimePicker(controller: habitCtrl),
                          ],
                        ],
                      );
                    }),
                    const SizedBox(height: 15,),
                    // Reminder Message Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reminder Message (optional)',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onSecondary,
                          ),
                        ),
                        const SizedBox(height: 5),
                        TextFormField(
                          controller: habitCtrl.reminderMessageCtrl,
                          maxLines: 2,
                          decoration: InputDecoration(
                            hintText: 'Add a personal nudge, we\'ll send this to motivate you',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: theme.dividerColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
                            ),
                          ),
                          onChanged: (value) => setState(() {}),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 100), // Extra space for button
            ],
          ),

          // --- Fixed Save Button at the bottom ---
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.black.withOpacity(0.1),
                //     blurRadius: 10,
                //     offset: const Offset(0, -5),
                //   ),
                // ],
              ),
              child: ElevatedButton(
                onPressed: () async {
                  bool isValid = habitCtrl.validateForm();
                  if (!isValid) {
                    Get.snackbar(
                      'Incomplete Form',
                      'Please fill in all required fields.',
                      backgroundColor: theme.colorScheme.errorContainer,
                      colorText: Colors.white,
                      margin: const EdgeInsets.all(16),
                      duration: const Duration(seconds: 3),
                    );
                    return;
                  }

                  try {
                    if (isEditing) {
                      await habitCtrl.updateHabit(widget.habitToEdit!);
                      Get.snackbar(
                        'Success',
                        'Habit updated successfully!',
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                        duration: const Duration(seconds: 2),
                      );
                    } else {
                      await habitCtrl.createHabit();
                      Get.snackbar(
                        'Success:',
                        'Habit created successfully!',
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                        duration: const Duration(seconds: 2),
                      );
                    }

                    habitCtrl.clearForm();
                    final args = Get.arguments;
                    final fromHabitSelection = args != null && args['fromHabitSelection'] == true;

                    if (fromHabitSelection) {
                      Get.offAllNamed(Routes.pages);
                    } else {
                      Get.until((route) => Get.currentRoute == Routes.pages);
                    }
                  } catch (e) {
                    Get.snackbar(
                      'Error',
                      'Failed to ${isEditing ? 'update' : 'create'} habit: $e',
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                      margin: const EdgeInsets.all(16),
                      duration: const Duration(seconds: 3),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  backgroundColor: theme.colorScheme.primary,
                ),
                child: Center(
                  child: Text(
                    isEditing ? 'Update Habit' : 'Save',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onPrimary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
