class PinflInfo {
  final String pinfl;
  final DateTime birthDate;
  final String gender;
  final String century;
  final int regionCode;

  const PinflInfo({
    required this.pinfl,
    required this.birthDate,
    required this.gender,
    required this.century,
    required this.regionCode,
  });

  @override
  String toString() =>
      'PinflInfo(pinfl: $pinfl, birthDate: $birthDate, gender: $gender, century: $century, regionCode: $regionCode)';
}
