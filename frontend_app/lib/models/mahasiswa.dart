class Mahasiswa {
  final int? id;
  final String nim;
  final String nama;
  final String jurusan;
  final String email;
  final String? createdAt;
  final String? updatedAt;

  Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.email,
    this.createdAt,
    this.updatedAt,
  });

  // Convert JSON to Mahasiswa object
  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      id: json['id'] != null ? int.parse(json['id'].toString()) : null,
      nim: json['nim'] ?? '',
      nama: json['nama'] ?? '',
      jurusan: json['jurusan'] ?? '',
      email: json['email'] ?? '',
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  // Convert Mahasiswa object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nim': nim,
      'nama': nama,
      'jurusan': jurusan,
      'email': email,
    };
  }

  // Create a copy with updated fields
  Mahasiswa copyWith({
    int? id,
    String? nim,
    String? nama,
    String? jurusan,
    String? email,
    String? createdAt,
    String? updatedAt,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      nama: nama ?? this.nama,
      jurusan: jurusan ?? this.jurusan,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}