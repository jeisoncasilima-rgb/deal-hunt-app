class AppValidator {
  AppValidator._();

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) return 'Este campo es requerido';
    return null;
  }

  static String? percetage(String? value) {
    if (value == null || value.trim().isEmpty) return 'Este campo es requerido';
    final num = double.tryParse(value);
    if (num == null || num < 1 || num > 100)
      return 'ingrese un porcentaje de 1 a 100';
    return null;
  }

  static String? futureDate(DateTime? date) {
    if (date == null) return 'seleccione una fecha';
    if (date.isBefore(DateTime.now())) return 'la fecha debe ser futura';
    return null;
  }
}
