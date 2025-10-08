import 'package:flutter_test/flutter_test.dart';
import 'package:unit_testing/counter.dart';

void main() {
  // given when then
  // every test should be independent
  group(
    "counter class: ",
    () {
      test(
        "given counter class when it is instantiated then the value of counter should be 0",
        () {
          // arrange
          final counter = Counter();

          // act
          final value = counter.count;

          // assert
          expect(value, 0);
        },
      );

      test(
        "given counter class when it is incremented then the value of counter should be 1",
        () {
          // arrange
          final counter = Counter();

          // act
          counter.setIncreaseCount();
          final value = counter.count;

          // assert
          expect(value, 1);
        },
      );

      test(
        "give counter class when it is decremented then the value of counter should be -1",
        () {
          // arrange
          final counter = Counter();

          // act
          counter.setDecrementCount();
          final value = counter.count;

          // assert
          expect(value, -1);
        },
      );
    },
  );
}
