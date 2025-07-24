// utils/duration_utils.dart -----------------------------------------------
int minutesFromString(String input) {
  // Exemples acceptés : "10", "10 min", "1h", "1h15", "2h 5 min"
  final hExp = RegExp(r'(\d+)\s*h');
  final mExp = RegExp(r'(\d+)\s*min|\b(\d+)\b');

  int hours = 0;
  int minutes = 0;

  final hMatch = hExp.firstMatch(input);
  if (hMatch != null) hours = int.parse(hMatch.group(1)!);

  final mMatch = mExp.firstMatch(input.replaceAll(hExp, ''));
  if (mMatch != null) {
    // On récupère le 1er groupe non‐null parmi les deux
    minutes = int.parse(mMatch.group(1) ?? mMatch.group(2)!);
  }

  return hours * 60 + minutes;
}
