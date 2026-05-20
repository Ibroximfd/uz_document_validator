class ValidationResult {
  final bool isValid;
  final String? errorMessage;
  final String? formattedValue;

  const ValidationResult({
    required this.isValid,
    this.errorMessage,
    this.formattedValue,
  });

  const ValidationResult.valid({this.formattedValue})
      : isValid = true,
        errorMessage = null;

  const ValidationResult.invalid(this.errorMessage)
      : isValid = false,
        formattedValue = null;

  @override
  String toString() =>
      'ValidationResult(isValid: $isValid, error: $errorMessage)';
}
