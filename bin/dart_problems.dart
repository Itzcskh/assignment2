// Returns the sum of all even numbers in the given list.
int sumEvenNumbers(List<int> numbers) {
  int sum = 0;
  for (final int number in numbers) {
    if (number.isEven) {
      sum += number;
    }
  }
  return sum;
}

// Returns a map containing each word and how many times it appears.
Map<String, int> countWordOccurrences(List<String> words) {
  final Map<String, int> counts = {};
  for (final String word in words) {
    counts[word] = (counts[word] ?? 0) + 1;
  }
  return counts;
}

// Represents a student with a name and GPA.
class Student {
  final String name;
  final double gpa;

  const Student({
    required this.name,
    required this.gpa,
  });

  // Returns true when GPA is 3.5 or higher.
  bool isHonors() {
    return gpa >= 3.5;
  }

  @override
  String toString() {
    return 'Student(name: $name, gpa: ${gpa.toStringAsFixed(2)})';
  }
}

void main() {
  // Test sumEvenNumbers
  final List<int> sampleNumbers = [1, 4, 7, 10, 12, 15, 2];
  final int evenSum = sumEvenNumbers(sampleNumbers);
  print('Sum of even numbers: $evenSum');

  // Test countWordOccurrences
  final List<String> sampleWords = [
    'dart',
    'flutter',
    'dart',
    'widget',
    'flutter',
    'dart',
  ];
  final Map<String, int> wordCounts = countWordOccurrences(sampleWords);
  print('Word occurrences: $wordCounts');

  // Create five Student objects, filter honors students, and sort by GPA descending.
  final List<Student> students = [
    Student(name: 'Tariq', gpa: 3.85),
    Student(name: 'Lama', gpa: 3.40),
    Student(name: 'Faisal', gpa: 4.10),
    Student(name: 'Noura', gpa: 3.50),
    Student(name: 'Omar', gpa: 2.95),
  ];

  final List<Student> honorsStudents =
      students.where((Student student) => student.isHonors()).toList()
        ..sort((Student a, Student b) => b.gpa.compareTo(a.gpa));

  print('Honors students (highest to lowest GPA):');
  for (final Student student in honorsStudents) {
    print(student);
  }
}
