import 'package:flutter_test/flutter_test.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';

void main() {
  group('Vitamin', () {
    const testId = 'test-id-123';
    const testName = 'Vitamin D3';
    const testDosage = '1000 IU';
    const testFrequency = 'Once daily';
    const testRemaining = '30/60';
    const testTimeToEat = 'With breakfast';
    const testImageUrl = 'https://example.com/image.png';

    group('Constructor', () {
      test('should create a Vitamin instance with all required fields', () {
        const vitamin = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        expect(vitamin.id, testId);
        expect(vitamin.name, testName);
        expect(vitamin.dosage, testDosage);
        expect(vitamin.frequency, testFrequency);
        expect(vitamin.remaining, testRemaining);
        expect(vitamin.timeToEat, testTimeToEat);
        expect(vitamin.imageUrl, isNull);
      });

      test('should create a Vitamin instance with optional imageUrl', () {
        const vitamin = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: testImageUrl,
        );

        expect(vitamin.imageUrl, testImageUrl);
      });
    });

    group('Factory Constructor - create', () {
      test('should create a Vitamin with auto-generated ID', () {
        final vitamin = Vitamin.create(
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        expect(vitamin.id, isNotEmpty);
        expect(vitamin.id, isNot(testId)); // Should be different from static test ID
        expect(vitamin.name, testName);
        expect(vitamin.dosage, testDosage);
        expect(vitamin.frequency, testFrequency);
        expect(vitamin.remaining, testRemaining);
        expect(vitamin.timeToEat, testTimeToEat);
      });

      test('should create a Vitamin with optional imageUrl', () {
        final vitamin = Vitamin.create(
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: testImageUrl,
        );

        expect(vitamin.imageUrl, testImageUrl);
      });

      test('should generate unique IDs for each Vitamin created', () {
        final vitamin1 = Vitamin.create(
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        final vitamin2 = Vitamin.create(
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        expect(vitamin1.id, isNot(equals(vitamin2.id)));
      });
    });

    group('Equatable', () {
      test('should be equal when all properties are the same', () {
        const vitamin1 = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: testImageUrl,
        );

        const vitamin2 = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: testImageUrl,
        );

        expect(vitamin1, equals(vitamin2));
        expect(vitamin1.hashCode, equals(vitamin2.hashCode));
      });

      test('should not be equal when id differs', () {
        const vitamin1 = Vitamin(
          id: 'id-1',
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        const vitamin2 = Vitamin(
          id: 'id-2',
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        expect(vitamin1, isNot(equals(vitamin2)));
      });

      test('should not be equal when name differs', () {
        const vitamin1 = Vitamin(
          id: testId,
          name: 'Vitamin D3',
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        const vitamin2 = Vitamin(
          id: testId,
          name: 'Vitamin C',
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        expect(vitamin1, isNot(equals(vitamin2)));
      });

      test('should not be equal when imageUrl differs', () {
        const vitamin1 = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: 'https://example.com/image1.png',
        );

        const vitamin2 = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: 'https://example.com/image2.png',
        );

        expect(vitamin1, isNot(equals(vitamin2)));
      });

      test('should handle null imageUrl correctly in equality', () {
        const vitamin1 = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
        );

        const vitamin2 = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: testImageUrl,
        );

        expect(vitamin1, isNot(equals(vitamin2)));
      });
    });

    group('Props', () {
      test('should return all properties in props', () {
        const vitamin = Vitamin(
          id: testId,
          name: testName,
          dosage: testDosage,
          frequency: testFrequency,
          remaining: testRemaining,
          timeToEat: testTimeToEat,
          imageUrl: testImageUrl,
        );

        expect(vitamin.props, equals([
          testId,
          testName,
          testDosage,
          testFrequency,
          testRemaining,
          testTimeToEat,
          testImageUrl,
        ]));
      });
    });
  });
}
