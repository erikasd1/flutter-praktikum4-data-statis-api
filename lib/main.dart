import 'package:flutter/material.dart';
import 'produk_page.dart'; // Impor halaman produk

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Produk',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ProdukPage(), // Mulai aplikasi di halaman ProdukPage
      debugShowCheckedModeBanner: false,
    );
  }
}

///////////////////////////////////////////////////
// DAFTAR TUGAS

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Manipulasi Data',
//       theme: ThemeData(primarySwatch: Colors.purple),
//       home: const TodoListPage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// // 1. Ubah menjadi StatefulWidget
// class TodoListPage extends StatefulWidget {
//   const TodoListPage({super.key});

//   @override
//   State<TodoListPage> createState() => _TodoListPageState();
// }

// class _TodoListPageState extends State<TodoListPage> {
//   // 2. Simpan data di dalam State
//   final List<String> _tasks = ["Belajar Flutter", "Makan Siang", "Tidur"];
  
//   // 3. Controller untuk TextField
//   final TextEditingController _taskController = TextEditingController();

//   // 4. Fungsi untuk menambah data
//   void _addTask() {
//     if (_taskController.text.isNotEmpty) {
//       // 5. Gunakan setState() untuk memberi tahu Flutter agar me-render ulang UI
//       setState(() {
//         _tasks.add(_taskController.text);
//       });
//       _taskController.clear(); // Kosongkan field setelah ditambahkan
//       Navigator.pop(context); // Tutup dialog
//     }
//   }

//   // 6. Fungsi untuk menghapus data
//   void _deleteTask(int index) {
//     setState(() {
//       _tasks.removeAt(index);
//     });
//   }

//   // Fungsi untuk menampilkan dialog tambah
//   void _showAddTaskDialog() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Tugas Baru"),
//           content: TextField(
//             controller: _taskController,
//             autofocus: true,
//             decoration: const InputDecoration(labelText: "Nama Tugas"),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Batal"),
//             ),
//             ElevatedButton(
//               onPressed: _addTask, // Panggil fungsi tambah
//               child: const Text("Simpan"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Daftar Tugas"),
//       ),
//       body: ListView.builder(
//         itemCount: _tasks.length,
//         itemBuilder: (context, index) {
//           final task = _tasks[index];
//           return Card(
//             margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
//             child: ListTile(
//               title: Text(task),
//               // 7. Tambahkan aksi hapus
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 onPressed: () => _deleteTask(index), // Panggil fungsi hapus
//               ),
//               onLongPress: () {
//                 // (Contoh interaksi lain)
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("Tugas: $task")),
//                 );
//               },
//             ),
//           );
//         },
//       ),
//       // 8. Tombol untuk menambah data
//       floatingActionButton: FloatingActionButton(
//         onPressed: _showAddTaskDialog, // Panggil dialog
//         tooltip: 'Tambah Tugas',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

/////////////////////////////////////////////////////
// DAFTAR TUGAS SORTING

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Manipulasi Data',
//       theme: ThemeData(primarySwatch: Colors.purple),
//       home: const TodoListPage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// // 1. Ubah menjadi StatefulWidget
// class TodoListPage extends StatefulWidget {
//   const TodoListPage({super.key});

//   @override
//   State<TodoListPage> createState() => _TodoListPageState();
// }

// class _TodoListPageState extends State<TodoListPage> {
//   // 2. Simpan data di dalam State
//   final List<String> _tasks = ["Belajar Flutter", "Makan Siang", "Tidur"];

//   // 3. Controller untuk TextField
//   final TextEditingController _taskController = TextEditingController();

//   bool _isSortedAsc = false; // Status urutan (false = default)

//   // 4. Fungsi untuk menambah data
//   // void _addTask() {
//   //   if (_taskController.text.isNotEmpty) {
//   //     // 5. Gunakan setState() untuk memberi tahu Flutter agar me-render ulang UI
//   //     setState(() {
//   //       _tasks.add(_taskController.text);
//   //     });
//   //     _taskController.clear(); // Kosongkan field setelah ditambahkan
//   //     Navigator.pop(context); // Tutup dialog
//   //   }
//   // }
//   void _addTask() {
//     if (_taskController.text.isNotEmpty) {
//       setState(() {
//         // Masukkan di indeks 0 agar muncul di paling atas
//         _tasks.insert(0, _taskController.text);
//       });
//       _taskController.clear();
//       Navigator.pop(context);
//     }
//   }

//   // 6. Fungsi untuk menghapus data
//   void _deleteTask(int index) {
//     setState(() {
//       _tasks.removeAt(index);
//     });
//   }

//   // Fungsi urutkan abjad
//   void _sortTasks() {
//     setState(() {
//       if (_isSortedAsc) {
//         // Jika sedang A-Z, ubah jadi Z-A
//         _tasks.sort((a, b) => b.toLowerCase().compareTo(a.toLowerCase()));
//       } else {
//         // Urutkan dari A-Z tanpa peduli huruf besar/kecil
//         _tasks.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
//       }
//       _isSortedAsc = !_isSortedAsc; // Toggle urutan
//     });
//   }

//   // Fungsi untuk menampilkan dialog tambah
//   void _showAddTaskDialog() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Tugas Baru"),
//           content: TextField(
//             controller: _taskController,
//             autofocus: true,
//             decoration: const InputDecoration(labelText: "Nama Tugas"),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Batal"),
//             ),
//             ElevatedButton(
//               onPressed: _addTask, // Panggil fungsi tambah
//               child: const Text("Simpan"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Daftar Tugas"),
//         actions: [
//           IconButton(
//             tooltip: _isSortedAsc ? 'Urutkan Z-A' : 'Urutkan A-Z',
//             icon: Icon(_isSortedAsc ? Icons.sort_by_alpha : Icons.sort),
//             onPressed: _sortTasks, // Tombol urutkan
//           ),
//         ],
//       ),
//       body: ListView.builder(
//         itemCount: _tasks.length,
//         itemBuilder: (context, index) {
//           final task = _tasks[index];
//           return Card(
//             margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
//             child: ListTile(
//               title: Text(task),
//               // 7. Tambahkan aksi hapus
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 onPressed: () => _deleteTask(index), // Panggil fungsi hapus
//               ),
//               onLongPress: () {
//                 // (Contoh interaksi lain)
//                 ScaffoldMessenger.of(
//                   context,
//                 ).showSnackBar(SnackBar(content: Text("Tugas: $task")));
//               },
//             ),
//           );
//         },
//       ),
//       // 8. Tombol untuk menambah data
//       floatingActionButton: FloatingActionButton(
//         onPressed: _showAddTaskDialog, // Panggil dialog
//         tooltip: 'Tambah Tugas',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

/////////////////////////////////////////////////////
// API PUBLIK SEDERHANA

// // File: lib/main.dart (MODIFIKASI)

// import 'package:flutter/material.dart';
// import 'post_page.dart'; // <-- UBAH INI

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi API',
//       theme: ThemeData(
//         primarySwatch: Colors.purple, // Ganti tema biar beda
//       ),
//       home: const PostPage(), // <-- UBAH INI
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

///////////////////////////////////////////////////

// // File: lib/main.dart (MODIFIKASI)

// import 'package:flutter/material.dart';
// import 'post_page.dart'; // <-- UBAH INI

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
// 	return MaterialApp(
//   	title: 'Aplikasi API',
//   	theme: ThemeData(
//     	primarySwatch: Colors.purple, // Ganti tema biar beda
//   	),
//   	home: const PostPage(), // <-- UBAH INI
//   	debugShowCheckedModeBanner: false,
// 	);
//   }
// }

///////////////////////////////////////////////////////////////////////////////
// API AUTENTIKASI WEATHER (API KEY)

// // File: lib/main.dart (MODIFIKASI TERAKHIR)

// import 'package:flutter/material.dart';
// import 'weather_page.dart'; // <-- UBAH INI

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Aplikasi Cuaca',
//       theme: ThemeData(
//         primarySwatch: Colors.indigo, // Ganti tema lagi
//       ),
//       home: const WeatherPage(), // <-- UBAH INI
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
