/// Marks a string as hardcoded for easy search when adding localization.
/// Search for `.hardcoded` to find all strings that need translation.
extension StringHardcoded on String {
  String get hardcoded => this;
}
