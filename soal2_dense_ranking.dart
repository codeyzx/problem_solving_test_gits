// ranked scores -> remove duplicates -> results in unique scores -> for each player score, find the correct rank using binary search on the unique scores.
List<int> calculateDenseRanks(List<int> rankedScores, List<int> playerScores) {
  final uniqueScores = _uniqueDescendingScores(rankedScores);
  final ranks = <int>[];

  for (final score in playerScores) {
    ranks.add(_rankForScore(uniqueScores, score));
  }

  return ranks;
}

// removes duplicates from the ranked scores while maintaining descending order.
// ex: input: [100, 100, 50, 40, 40, 20, 10] -> output: [100, 50, 40, 20, 10]
List<int> _uniqueDescendingScores(List<int> scores) {
  final uniqueScores = <int>[];

  // Ranked scores are already sorted (ex: [100, 100, 50, 40, 40, 20, 10]), so adjacent duplicates can be skipped.
  for (final score in scores) {
    if (uniqueScores.isEmpty || uniqueScores.last != score) {
      uniqueScores.add(score);
    }
  }

  return uniqueScores;
}

int _rankForScore(List<int> uniqueDescendingScores, int score) {
  var low = 0;
  var high = uniqueDescendingScores.length - 1;
  var insertionIndex = uniqueDescendingScores.length;

  // Using binary search to find the correct rank for the player's score in the unique descending scores.
  // Linear search would be inefficient for large lists, so binary search is used.
  while (low <= high) {
    final middle = low + ((high - low) ~/ 2);
    final middleScore = uniqueDescendingScores[middle];

    // Descending order means if player's score is greater than or equal to the middle score, we need to search in the left half (lower ranks).
    if (score >= middleScore) {
      insertionIndex = middle;
      high = middle - 1;
    } else {
      low = middle + 1;
    }
  }

  // +1 because array index using 0-based indexing, but ranks are 1-based.
  return insertionIndex + 1;
}

void main() {
  print('Soal 2 - Dense Ranking');
  print('');

  final rankedScores1 = <int>[100, 100, 50, 40, 40, 20, 10];
  final playerScores1 = <int>[5, 25, 50, 120];
  print('Test Case 1');
  print('Input: ranked = $rankedScores1, player = $playerScores1');
  print('Output: ${calculateDenseRanks(rankedScores1, playerScores1)}');
  print('');

  final rankedScores2 = <int>[100, 90, 90, 80, 75, 60];
  final playerScores2 = <int>[50, 65, 77, 90, 102];
  print('Test Case 2');
  print('Input: ranked = $rankedScores2, player = $playerScores2');
  print('Output: ${calculateDenseRanks(rankedScores2, playerScores2)}');
  print('');

  final rankedScores3 = <int>[200, 180, 180, 150, 120, 100, 100, 60];
  final playerScores3 = <int>[60, 110, 150, 190, 210];
  print('Test Case 3');
  print('Input: ranked = $rankedScores3, player = $playerScores3');
  print('Output: ${calculateDenseRanks(rankedScores3, playerScores3)}');
}
