import 'package:email_validator/email_validator.dart';

import 'Widgets/helpers.dart';

void main() {
  test("Test e-mails", () {
    expect(
      EmailValidator.validate("Naseralmuosa797@gmail.com.if"),
      isTrue,
    );
  });
}
