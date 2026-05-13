List<int> calculate(int count) {
  // prevent negative or zero input, as the sequence is defined for positive integers.
  if (count <= 0) {
    return <int>[];
  }

  final sequence = <int>[];
  for (var index = 0; index < count; index++) {
    // A000124 using lazy caterer's sequence formula: T(n) = n(n + 1) / 2 + 1
    // basically it's from the formula of triangular numbers + 1.
    // triangular number T(n) = n(n + 1) / 2, so we add 1 to get the A000124 sequence.
    sequence.add((index * (index + 1) ~/ 2) + 1);
  }
  return sequence;
}

void main() {
  print('Soal 1 - A000124');
  print('');

  final input1 = 5;
  print('Test Case 1');
  print('Input: n = $input1');
  print('Output: ${calculate(input1).join('-')}');
  print('');

  final input2 = 7;
  print('Test Case 2');
  print('Input: n = $input2');
  print('Output: ${calculate(input2).join('-')}');
  print('');

  final input3 = 10;
  print('Test Case 3');
  print('Input: n = $input3');
  print('Output: ${calculate(input3).join('-')}');
}
