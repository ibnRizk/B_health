class Validators {
  static String? nationalIdValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "الرقم القومي مطلوب";
    }

    if (!RegExp(r'^\d{14}$').hasMatch(value)) {
      return "الرقم القومي يجب أن يتكون من 14 رقم فقط";
    }

    int firstDigit = int.parse(value[0]);
    if (firstDigit != 2 && firstDigit != 3) {
      return "الرقم القومي غير صحيح (يجب أن يبدأ بـ 2 أو 3)";
    }

    try {
      String yearPrefix = (firstDigit == 2) ? "19" : "20";
      int year = int.parse(
        yearPrefix + value.substring(1, 3),
      );
      int month = int.parse(value.substring(3, 5));
      int day = int.parse(value.substring(5, 7));

      DateTime birthDate = DateTime(year, month, day);

      if (birthDate.isAfter(DateTime.now())) {
        return "تاريخ الميلاد لا يمكن أن يكون في المستقبل";
      }
    } catch (e) {
      return "تاريخ الميلاد غير صحيح داخل الرقم القومي";
    }

    return null;
  }

  static String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty)
      return "الاسم مطلوب";

    if (value.trim().length < 3)
      return "الاسم يجب أن يكون 3 أحرف على الأقل";
    if (value.trim().length > 50)
      return "الاسم طويل جدًا (50 حرف كحد أقصى)";

    if (!RegExp(
      r'^[\u0600-\u06FFa-zA-Z ]+$',
    ).hasMatch(value)) {
      return "الاسم يجب أن يحتوي على حروف فقط";
    }

    return null;
  }

  static String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty)
      return "رقم الهاتف مطلوب";

    String phone = value.trim();
    if (!RegExp(r'^\+?\d+$').hasMatch(phone))
      return "رقم الهاتف يجب أن يحتوي على أرقام فقط";

    if (phone.startsWith("+20"))
      phone = phone.substring(3);
    else if (phone.startsWith("0020"))
      phone = phone.substring(4);

    if (!phone.startsWith("01"))
      return "رقم الهاتف يجب أن يبدأ بـ 01";
    if (phone.length != 11)
      return "رقم الهاتف يجب أن يتكون من 11 رقم";

    return null;
  }

  static String? addressValidator(String? value) {
    if (value == null || value.trim().isEmpty)
      return "العنوان مطلوب";

    if (value.trim().length < 3) return "العنوان قصير جدًا";
    if (value.trim().length > 100)
      return "العنوان طويل جدًا";

    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty)
      return "الرقم السري مطلوب";

    if (!RegExp(r'^[0-9]{6}$').hasMatch(value))
      return "الرقم السري يجب أن يكون مكون من 6 أرقام";

    return null;
  }

  static String? genderValidator(String? value) {
    if (value == null || value.isEmpty)
      return "يجب اختيار الجنس";
    return null;
  }

  static String? nationalityValidator(String? value) {
    if (value == null || value.isEmpty)
      return "يجب اختيار الجنسية";
    return null;
  }

  static Map<String, String?> validateAll({
    required String? nationalId,
    required String? name,
    required String? phone,
    required String? address,
    required String? password,
    required String? gender,
    required String? nationality,
  }) {
    return {
      "nationalId": nationalIdValidator(nationalId),
      "name": nameValidator(name),
      "phone": phoneValidator(phone),
      "address": addressValidator(address),
      "password": passwordValidator(password),
      "gender": genderValidator(gender),
      "nationality": nationalityValidator(nationality),
    };
  }
}
