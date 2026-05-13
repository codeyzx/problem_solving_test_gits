// validate input -> convert string to mutable character list -> make minimum changes to form a palindrome -> use remaining changes to maximize the palindrome value.
String highestPalindrome(String value, int k) {
  // Return -1 if k is invalid, input is empty, or contains non-numeric characters.
  if (k < 0 || value.isEmpty || !_isNumeric(value, 0)) {
    return '-1';
  }

  final digits = _toCharacterList(value, 0, <String>[]);
  // Tracks which digit pairs were modified in the first pass, allowing cheaper upgrades later.
  final changed = List<bool>.filled(digits.length, false);

  // First pass: make the value a palindrome using the minimum required changes.
  final remainingChanges = _makePalindrome(
    digits,
    changed,
    0,
    digits.length - 1,
    k,
  );

  // If not enough changes are available to form a palindrome, return -1.
  if (remainingChanges < 0) {
    return '-1';
  }

  // Second pass: maximize the palindrome value using any remaining changes.
  _maximizePalindrome(digits, changed, 0, digits.length - 1, remainingChanges);

  // Convert the modified character list back into a string.
  return _joinCharacters(digits, 0, StringBuffer());
}

// Recursively checks whether every character in the input is a numeric digit.
bool _isNumeric(String value, int index) {
  if (index == value.length) {
    return true;
  }

  final code = value.codeUnitAt(index);
  // ASCII codes for '0' to '9' are 48 to 57, so any character outside this range is not numeric.
  if (code < 48 || code > 57) {
    return false;
  }

  return _isNumeric(value, index + 1);
}

// Converts the immutable input string into a mutable character list using recursion.
List<String> _toCharacterList(String value, int index, List<String> result) {
  if (index == value.length) {
    return result;
  }

  result.add(value[index]);
  return _toCharacterList(value, index + 1, result);
}

int _makePalindrome(
  List<String> digits,
  List<bool> changed,
  int left,
  int right,
  int remainingChanges,
) {
  if (remainingChanges < 0) {
    return -1;
  }

  // Base case: all mirrored digit pairs have been processed.
  if (left >= right) {
    return remainingChanges;
  }

  // If both digits already match, move inward without using any changes.
  // ex: input "3943" -> after first pass becomes "3993", so the middle digits '9' and '9' are already equal, allowing us to skip them and save changes for maximizing the palindrome later.
  if (digits[left] == digits[right]) {
    return _makePalindrome(
      digits,
      changed,
      left + 1,
      right - 1,
      remainingChanges,
    );
  }

  // Replace the smaller digit with the larger one to preserve the highest possible value.
  // ex: input "3943" -> after first pass becomes "3993", we change '4' to '9' instead of '3' to '4' to get the highest palindrome value with the minimum changes.
  if (digits[left].codeUnitAt(0) > digits[right].codeUnitAt(0)) {
    digits[right] = digits[left];
  } else {
    digits[left] = digits[right];
  }

  // Mark both positions as changed for possible cheaper upgrades in the second pass.
  changed[left] = true;
  changed[right] = true;

  return _makePalindrome(
    digits,
    changed,
    left + 1,
    right - 1,
    remainingChanges - 1,
  );
}

void _maximizePalindrome(
  List<String> digits,
  List<bool> changed,
  int left,
  int right,
  int remainingChanges,
) {
  // Stop when no changes remain or all pairs have been processed.
  if (remainingChanges <= 0 || left > right) {
    return;
  }

  // For odd-length palindromes, the middle digit can always be upgraded to 9.
  if (left == right) {
    digits[left] = '9';
    return;
  }

  // Try to upgrade the current digit pair to 9 for the highest possible value.
  if (digits[left] != '9') {
    // If the pair was changed earlier, only one extra change is needed; otherwise, two.
    final changeCost = (changed[left] || changed[right]) ? 1 : 2;

    if (remainingChanges >= changeCost) {
      digits[left] = '9';
      digits[right] = '9';

      _maximizePalindrome(
        digits,
        changed,
        left + 1,
        right - 1,
        remainingChanges - changeCost,
      );
      return;
    }
  }

  // Skip this pair and continue checking inner pairs.
  _maximizePalindrome(digits, changed, left + 1, right - 1, remainingChanges);
}

// Recursively joins all characters into the final palindrome string.
String _joinCharacters(List<String> digits, int index, StringBuffer buffer) {
  if (index == digits.length) {
    return buffer.toString();
  }

  buffer.write(digits[index]);
  return _joinCharacters(digits, index + 1, buffer);
}

void main() {
  print('Soal 3 - Highest Palindrome');
  print('');

  final value1 = '3943';
  final k1 = 1;
  print('Test Case 1');
  print('Input: value = $value1, k = $k1');
  print('Output: ${highestPalindrome(value1, k1)}');
  print('');

  final value2 = '092282';
  final k2 = 3;
  print('Test Case 2');
  print('Input: value = $value2, k = $k2');
  print('Output: ${highestPalindrome(value2, k2)}');
  print('');

  final value3 = '0011';
  final k3 = 1;
  print('Test Case 3');
  print('Input: value = $value3, k = $k3');
  print('Output: ${highestPalindrome(value3, k3)}');
}
