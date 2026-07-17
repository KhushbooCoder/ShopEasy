class Validator {

  static bool isEmpty(String value){
    return value.trim().isEmpty;
  }

  static bool isEmail(String value){

    return value.contains("@") &&
        value.contains(".");

  }

}