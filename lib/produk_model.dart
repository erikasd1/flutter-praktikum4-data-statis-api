// IMPLEMENTASI LIST DATA STATIS

//// 1. Definisikan Model Data
class Produk {
  final String nama;
  final String deskripsi;
  final int harga;
  final String imageUrl; // Tambahan untuk gambar

  Produk({
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.imageUrl,
  });
}

///////////////////////////////////////////////////////////////////
// API PUBLIK SEDERHANA 

// File: lib/post_model.dart
// // (Ganti nama file dari produk_model.dart)

// class Post {
//   final int userId;
//   final int id;
//   final String title;
//   final String body;

//   Post({
// 	required this.userId,
// 	required this.id,
// 	required this.title,
// 	required this.body,
//   });

//   // 4. Factory constructor untuk parsing JSON
//   // Ini adalah fungsi yang mengubah data PETA (JSON)
//   // menjadi objek Post kita.
//   factory Post.fromJson(Map<String, dynamic> json) {
// 	return Post(
//   	userId: json['userId'],
//   	id: json['id'],
//   	title: json['title'],
//   	body: json['body'],
// 	);
//   }
// }
