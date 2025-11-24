import 'package:flutter/material.dart';

class FieldController extends ChangeNotifier {
  // Times
  TimeOfDay morningStart = const TimeOfDay(hour: 10, minute: 0);
  TimeOfDay morningEnd = const TimeOfDay(hour: 17, minute: 0);
  TimeOfDay eveningStart = const TimeOfDay(hour: 17, minute: 0);
  TimeOfDay eveningEnd = const TimeOfDay(hour: 2, minute: 0);

  // Prices / Inputs
  final TextEditingController morning5v5Price = TextEditingController(
    text: "300",
  );
  final TextEditingController evening5v5Price = TextEditingController(
    text: "300",
  );
  final TextEditingController dayMorningPrice = TextEditingController(
    text: "500",
  );
  final TextEditingController dayEveningPrice = TextEditingController(
    text: "500",
  );
  final TextEditingController minHoursController = TextEditingController(
    text: "1:30",
  );
  final TextEditingController footballRent = TextEditingController(text: "15");

  bool isSplit = true;

  // Toggle split
  void setSplit(bool v) {
    if (isSplit == v) return;
    isSplit = v;
    notifyListeners();
  }

  // Time helpers
  TimeOfDay _addHour(TimeOfDay t, int delta) {
    var h = (t.hour + delta) % 24;
    if (h < 0) h += 24;
    return TimeOfDay(hour: h, minute: t.minute);
  }

  void incMorningStart() {
    morningStart = _addHour(morningStart, 1);
    notifyListeners();
  }

  void decMorningStart() {
    morningStart = _addHour(morningStart, -1);
    notifyListeners();
  }

  void incMorningEnd() {
    morningEnd = _addHour(morningEnd, 1);
    notifyListeners();
  }

  void decMorningEnd() {
    morningEnd = _addHour(morningEnd, -1);
    notifyListeners();
  }

  void incEveningStart() {
    eveningStart = _addHour(eveningStart, 1);
    notifyListeners();
  }

  void decEveningStart() {
    eveningStart = _addHour(eveningStart, -1);
    notifyListeners();
  }

  void incEveningEnd() {
    eveningEnd = _addHour(eveningEnd, 1);
    notifyListeners();
  }

  void decEveningEnd() {
    eveningEnd = _addHour(eveningEnd, -1);
    notifyListeners();
  }

  Future<void> pickTime(
    BuildContext context, {
    required bool morning,
    required bool start,
  }) async {
    final initial = morning
        ? (start ? morningStart : morningEnd)
        : (start ? eveningStart : eveningEnd);

    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null) return;

    if (morning) {
      if (start) {
        morningStart = picked;
      } else {
        morningEnd = picked;
      }
    } else {
      if (start) {
        eveningStart = picked;
      } else {
        eveningEnd = picked;
      }
    }
    notifyListeners();
  }

  // Number helpers (+/- 20 for normal prices, +10 for football)
  void adjustNumber(TextEditingController c, int step) {
    final v = int.tryParse(c.text.trim()) ?? 0;
    c.text = (v + step).toString();
    notifyListeners();
  }

  // Min hours +/- 30 mins with format H:MM
  void adjustMinHours(int minutesStep) {
    final parts = minHoursController.text.trim().split(':');
    int totalMins;
    if (parts.length == 2) {
      final h = int.tryParse(parts[0]) ?? 0;
      final m = int.tryParse(parts[1]) ?? 0;
      totalMins = h * 60 + m;
    } else {
      totalMins = int.tryParse(minHoursController.text) ?? 0;
    }
    totalMins = (totalMins + minutesStep).clamp(0, 24 * 60);
    final h2 = totalMins ~/ 60;
    final m2 = totalMins % 60;
    minHoursController.text = "$h2:${m2.toString().padLeft(2, '0')}";
    notifyListeners();
  }

  @override
  void dispose() {
    morning5v5Price.dispose();
    evening5v5Price.dispose();
    dayMorningPrice.dispose();
    dayEveningPrice.dispose();
    minHoursController.dispose();
    footballRent.dispose();
    super.dispose();
  }
}
