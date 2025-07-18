// Custom date/time picker widget
import 'package:intl/intl.dart';
import '../utils/export_files.dart';

class DateTimePicker extends StatefulWidget {
  final Function(DateTime) onDateTimeSelected;

  const DateTimePicker({super.key, required this.onDateTimeSelected});

  @override
  _DateTimePickerState createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  late DateTime _selectedDate;
  TimeOfDay _selectedTime = TimeOfDay.now();
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage++);
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration:const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage--);
    }
  }

  void _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: ColorHelper.grey400,
              onPrimary: Colors.white,
              surface: ColorHelper.whiteColor,
              onSurface: ColorHelper.primaryColor
            ),
            dialogBackgroundColor: Colors.white,
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: ColorHelper.primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedTime) {
      setState(() => _selectedTime = picked);
    }
  }

  void _confirmSelection() {
    final fullDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );
    widget.onDateTimeSelected(fullDateTime);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ColorHelper.whiteColor,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        height: 500,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Navigation header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentPage > 0)
                  GestureDetector(
                    onTap:  _prevPage,
                    child: const CircleAvatar(
                      radius: DimensHelper.dimens_18,
                      backgroundColor: ColorHelper.settingArrowColor,
                      child: Icon(Icons.arrow_back, color: ColorHelper.primaryColor, size: DimensHelper.dimens_20),
                    ),
                  )
                else
                  const  SizedBox(width: 48),
                Text(
                  ['Select Date', 'Select Time', 'Confirm'][_currentPage],
                  style: const TextStyle(fontSize: 18,
                      color: ColorHelper.primaryColor,
                      fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: context.pop,
                  child: const CircleAvatar(
                    radius: DimensHelper.dimens_18,
                    backgroundColor: ColorHelper.settingArrowColor,
                    child: Icon(Icons.close_rounded, color: ColorHelper.primaryColor, size: DimensHelper.dimens_20),
                  ),
                )
              ],
            ),
            const Divider(color: ColorHelper.grey200,height: DimensHelper.dimens_30,),

            // Page content
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildDateSelector(),
                  // Time selection page
                  _buildTimeSelector(),

                  // Confirmation page
                  _buildConfirmation(),
                ],
              ),
            ),

            // Navigation footer
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    Expanded(
                      child: CommonButton(
                        bgColor: ColorHelper.whiteColor,
                        onPress: _prevPage,
                        buttonText: AppString.goBack,
                        buttonTextColor: ColorHelper.primaryColor,
                      ),
                    )
                  else
                    const SizedBox(),
                  const SizedBox(width: 20.0),
                  Expanded(
                    child: CommonButton(
                      onPress:  _currentPage < 2 ? _nextPage : _confirmSelection,
                      buttonText:  _currentPage == 2 ? AppString.confirm : AppString.next,
                      bgColor: ColorHelper.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return Column(
      children: [
        // Month/year header
        Text(
          DateFormat('MMMM yyyy').format(_selectedDate),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: DimensHelper.dimens_20),
        // Day headers
        Row(
          children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
              .map((day) => Expanded(
            child: Center(
              child: Text(
                day,
                style: TextStyle(
                  color: day == 'S' ? Colors.red : Colors.black54,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ))
              .toList(),
        ),

        // Calendar grid
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
            padding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_10),
            itemCount: 42, // 6 weeks
            itemBuilder: (context, index) {
              final firstDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
              final weekDayOffset = firstDayOfMonth.weekday % 7;
              final day = index - weekDayOffset + 1;

              DateTime dayDate;
              if (day < 1) {
                dayDate = DateTime(_selectedDate.year, _selectedDate.month - 1, 0).add(Duration(days: day));
              } else if (day > DateTime(_selectedDate.year, _selectedDate.month + 1, 0).day) {
                dayDate = DateTime(_selectedDate.year, _selectedDate.month + 1, day - DateTime(_selectedDate.year, _selectedDate.month + 1, 0).day);
              } else {
                dayDate = DateTime(_selectedDate.year, _selectedDate.month, day);
              }

              final isCurrentMonth = dayDate.month == _selectedDate.month;
              final isSelected = dayDate.day == _selectedDate.day &&
                  dayDate.month == _selectedDate.month &&
                  dayDate.year == _selectedDate.year;
              final isToday = dayDate.day == DateTime.now().day &&
                  dayDate.month == DateTime.now().month &&
                  dayDate.year == DateTime.now().year;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedDate = dayDate;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: isSelected ? ColorHelper.grey400 : Colors.transparent,
                    borderRadius: BorderRadius.circular(50),
                    border: isToday
                        ? Border.all(color: ColorHelper.activeStatusColor, width: 1)
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      dayDate.day.toString(),
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : isCurrentMonth
                            ? isToday ? ColorHelper.activeStatusColor : Colors.black
                            : Colors.grey,
                        fontWeight: isSelected || isToday
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSelector() {
    return Column(
      children: [
        const SizedBox(height: 10),
        // Digital clock display
        GestureDetector(
          onTap: () => _selectTime(context),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _selectedTime.format(context),
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold,color: ColorHelper.primaryColor),
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Tap to change time',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 30),

        // Time slots grid
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 2.0,
            ),
            itemCount: 24, // 24 hours
            itemBuilder: (context, index) {
              final hour = index;
              final isSelected = _selectedTime.hour == hour;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedTime = TimeOfDay(hour: hour, minute: 0);
                  });
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected ? ColorHelper.grey400 : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      '${hour.toString().padLeft(2, '0')}:00',
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmation() {
    final fullDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.calendar_today, size: 60, color: ColorHelper.grey400),
        const SizedBox(height: 20),
        const Text(
          'Selected Date & Time',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: ColorHelper.primaryColor),
        ),
        const SizedBox(height: 10),
        Text(
          DateFormat('EEEE, MMMM d, yyyy').format(fullDateTime),
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 5),
        Text(
          DateFormat('hh:mm a').format(fullDateTime),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: ColorHelper.primaryColor),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'Tap Confirm to save this selection',
            style: TextStyle(color: ColorHelper.blackColor),
          ),
        ),
      ],
    );
  }
}