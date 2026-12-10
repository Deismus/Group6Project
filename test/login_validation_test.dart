import 'package:flutter_test/flutter_test.dart';
import 'package:study_buddy_finder/validation/profile_validation.dart';

void main() {
  test('Criterion 3: empty username shows an error', () {
    expect(validateLogin('', 'Abc!@#12'), 'Username cannot be empty');
  });

  test('Criterion 3: empty password shows an error', () {
    expect(validateLogin('dylan123', ''), 'Password cannot be empty');
  });

  test('R2: a blank username is rejected on Register', () {
    expect(validateUsername(''), 'Username cannot be empty');
  });

  test('R2: a username with 4 digits is accepted on Register', () {
    expect(validateUsername('dylan1234'), isNull);
  });
}
