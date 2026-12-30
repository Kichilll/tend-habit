import 'package:flutter_test/flutter_test.dart';
import 'package:routine_checke/shared/models/user_model.dart';
import 'package:routine_checke/shared/models/habit_model.dart';
import 'package:routine_checke/shared/models/schedule_model.dart';
import 'package:routine_checke/shared/models/entry_model.dart';
import 'package:routine_checke/shared/models/group_model.dart';
import 'package:routine_checke/shared/models/reminder_model.dart';
import 'package:routine_checke/shared/models/share_model.dart';

void main() {
  group('Data Models Serialization Tests', () {
    test('UserModel serialization and deserialization', () {
      final now = DateTime.now();
      final user = UserModel(
        id: 'u123',
        email: 'test@example.com',
        displayName: 'Test User',
        isPremium: true,
        createdAt: now,
      );

      final map = user.toMap();
      final deserialized = UserModel.fromMap(map, 'u123');

      expect(deserialized.id, equals('u123'));
      expect(deserialized.email, equals('test@example.com'));
      expect(deserialized.displayName, equals('Test User'));
      expect(deserialized.isPremium, isTrue);
    });

    test('HabitModel serialization and deserialization', () {
      final now = DateTime.now();
      final habit = HabitModel(
        id: 'h101',
        userId: 'u123',
        name: 'Drink Water',
        intent: HabitIntent.build,
        trackingType: TrackingType.count,
        icon: 'water_drop',
        colorHex: '3B82F6',
        targetValue: 8.0,
        unit: 'glasses',
        createdAt: now,
      );

      final map = habit.toMap();
      final deserialized = HabitModel.fromMap(map, 'h101');

      expect(deserialized.id, equals('h101'));
      expect(deserialized.name, equals('Drink Water'));
      expect(deserialized.trackingType, equals(TrackingType.count));
      expect(deserialized.targetValue, equals(8.0));
      expect(deserialized.unit, equals('glasses'));
    });

    test('ScheduleModel serialization and deserialization', () {
      final now = DateTime.now();
      final schedule = ScheduleModel(
        habitId: 'h101',
        frequency: ScheduleFrequency.daily,
        targetDaysPerPeriod: 7,
        repeatDaysOfWeek: [1, 2, 3, 4, 5],
        startDate: now,
      );

      final map = schedule.toMap();
      final deserialized = ScheduleModel.fromMap(map, 'h101');

      expect(deserialized.habitId, equals('h101'));
      expect(deserialized.frequency, equals(ScheduleFrequency.daily));
      expect(deserialized.repeatDaysOfWeek, equals([1, 2, 3, 4, 5]));
    });

    test('EntryModel serialization and deserialization', () {
      final entry = EntryModel(
        id: 'e201',
        habitId: 'h101',
        userId: 'u123',
        date: '2026-12-30',
        value: 3.0,
        status: EntryStatus.partial,
        completedAt: DateTime.now(),
      );

      final map = entry.toMap();
      final deserialized = EntryModel.fromMap(map, 'e201');

      expect(deserialized.id, equals('e201'));
      expect(deserialized.date, equals('2026-12-30'));
      expect(deserialized.value, equals(3.0));
      expect(deserialized.status, equals(EntryStatus.partial));
    });

    test('GroupModel serialization and deserialization', () {
      final group = GroupModel(
        id: 'g301',
        userId: 'u123',
        name: 'Morning Routine',
        colorHex: '1B6A50',
        icon: 'wb_sunny',
        orderIndex: 1,
      );

      final map = group.toMap();
      final deserialized = GroupModel.fromMap(map, 'g301');

      expect(deserialized.id, equals('g301'));
      expect(deserialized.name, equals('Morning Routine'));
      expect(deserialized.orderIndex, equals(1));
    });

    test('ReminderModel serialization and deserialization', () {
      final reminder = ReminderModel(
        id: 'r401',
        habitId: 'h101',
        userId: 'u123',
        timeOfDay: '08:30',
        daysOfWeek: [1, 3, 5],
        isEnabled: true,
      );

      final map = reminder.toMap();
      final deserialized = ReminderModel.fromMap(map, 'r401');

      expect(deserialized.id, equals('r401'));
      expect(deserialized.timeOfDay, equals('08:30'));
      expect(deserialized.daysOfWeek, equals([1, 3, 5]));
      expect(deserialized.isEnabled, isTrue);
    });

    test('ShareModel serialization and deserialization', () {
      final now = DateTime.now();
      final share = ShareModel(
        id: 's501',
        ownerUserId: 'u123',
        sharedWithUserId: 'u456',
        permission: SharePermission.read,
        createdAt: now,
      );

      final map = share.toMap();
      final deserialized = ShareModel.fromMap(map, 's501');

      expect(deserialized.id, equals('s501'));
      expect(deserialized.ownerUserId, equals('u123'));
      expect(deserialized.sharedWithUserId, equals('u456'));
      expect(deserialized.permission, equals(SharePermission.read));
    });
  });
}
