class Validator {
  static String? validateValue(String? value) {
    if (value!.isEmpty) {
      return 'Please enter some data';
    }
    Pattern pattern = r'^[a-z A-Z]+$';
    RegExp regex = RegExp(pattern.toString());
    if (!regex.hasMatch(value) == false) {} else {
      return 'Please enter a valid name';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }


  static String? validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return 'OTP cannot be empty';
    }
    if (value.length < 6) {
      return 'Please enter a valid 6-digit OTP';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value!.isEmpty) {
      return 'Please enter Email Address';
    }
    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-z\-0-9]+\.)+[a-z]{2,}))$';
    RegExp regex = RegExp(pattern.toString());

    var matches = !regex.hasMatch(value);

    if (matches) {
      return 'Invalid Email';
    }
    return null;
  }

  static String? validateMobile(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }
    else if (value.startsWith("0")) {
      if (value.length != 11) {
        return 'Phone number must be 11 digits.';
      }
      if (value[1] != '3') {
        return 'Invalid number';
      }
    }
    else if (value.startsWith("92")) {
      if (value.length != 12) {
        return 'Phone number must be 12 digits.';
      }
      if (value.contains('920')) {
        return 'Third digit can\'t start with 0';
      }
    }
    else {
      return 'Phone number should start with 0 or 92';
    }

    return null;
  }
static String? validateMobile92(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter your phone number';
  }

  if (!value.startsWith("92")) {
    return 'Phone number must start with 92';
  }

  if (value.length != 12) {
    return 'Phone number must be 12 digits';
  }

  if (value[2] != '3') {
    return 'Third digit must be 3 (e.g. 923xxxxxxxx)';
  }

  return null; // valid
}


  static String? validatePass(value) {
    if (value.length <= 0) {
      return 'Please enter your password';
    } else if (value.length < 6) {
      return 'Password must not be less than 6 characters';
    }
    return null;
  }

  static String? validateNotEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'This feild must not be empty';
    }
    return null;
  }

  static String? validateCNIC(value) {
    if (value.length <= 0) {
      return 'Please enter your CNIC number';
    }
    else if (value.length < 15) {
      return 'CNIC number must be 13 digits';
    }
    return null;
  }

  static String? validateLicense(value){
    if(value.length <=0){
      return 'Please entre your License number';
    }
    else if(value.length < 19){
      return 'License must be 19 digits';
    }


    return null;


  }
  // static String? validateAccountNumber(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Please enter your Account Number';
  //   } else if (!RegExp(r'^\d{14}$').hasMatch(value)) {
  //     return 'Account Number must be 14 digits and contain only numbers';
  //   }
  //   return null;
  // }


  // static String? validateAccountNumber(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Please enter your Account Number';
  //   } else if (!RegExp(r'^\d{14}$').hasMatch(value)) {
  //     return 'Please enter a valid Account Number';
  //   }
  //   return null;
  // }
  static String? validateAccountNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a valid Account Number';
    } else if (RegExp(r'[^0-9]').hasMatch(value)) {
      return 'Account Number must contain only digits';
    } else if (value.length != 14) {
      return 'Account Number must be exactly 14 digits';
    }
    return null; // Valid acc
  }


  static String? validateEmpty(String? value) {
    if (value!.isEmpty) {
      return 'Please enter some data';
    }
    return null;

  }
  static String? validateName(String value) {
    if (value.isEmpty) {
      return 'Please input some data';
    }
    return null;
  }
  static String? validateAddress(String? address) {
    if (address == null || address.isEmpty) {
      return 'Please entre addresss';
    }

    Pattern pattern = r'^[a-zA-Z0-9\s.,<>!@#$%^&*()]*$';
    RegExp regex = RegExp(pattern.toString());

    if (!regex.hasMatch(address)) {
      return 'Please enter a valid address';
    }

    if (address.length < 5) {
      return 'Address must be at least 5 characters long';
    }

    return null;
  }

}
