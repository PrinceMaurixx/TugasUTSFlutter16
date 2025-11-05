class User {
  final String name;
  final String nim;
  final String prodi;
  final String semester;
  final String email;
  final int totalSks;
  final int completedSks;

  User({
    required this.name,
    required this.nim,
    required this.prodi,
    required this.semester,
    required this.email,
    this.totalSks = 110,       // default total SKS
    this.completedSks = 76,    // contoh SKS yang sudah selesai
  });
}
