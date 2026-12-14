# Laporan Praktikum Mandiri — Arsitektur MVC & MVVM

**Nama:** Muhammad Hasbiallah Habibi  
**NIM:** 362558302135  
**Kelas:** TRPL 2C  

---

## 1. Perbandingan Alur Data MVC dan MVVM

| Aspek | MVC (`lib/mvc/`) | MVVM (`lib/mvvm/`) |
| :--- | :--- | :--- |
| **Pengelola State** | `KontrolerTugas` memegang referensi `RepositoriTugas`, status `galat`, dan flag filter `hanyaBelumSelesai`. | `ViewModelTugas` (turunan `ChangeNotifier`) memegang referensi `RepositoriTugas`, status `galat`, dan flag filter `hanyaBelumSelesai`. |
| **Cara Pembaruan UI** | Kontroler memanggil *callback* `onPerubahan?.call()` yang terhubung ke `setState(() {})` milik `LayarMvc`. | ViewModel memanggil `notifyListeners()`, lalu `ListenableBuilder` pada `LayarMvvm` membangun ulang `PanelTugas` secara reaktif. |
| **Ketergantungan ke UI** | Kontroler tidak mengimpor `material.dart`, tetapi menerima *callback* penyegar dari layar. | ViewModel murni Dart/Foundation dan tidak memiliki referensi maupun *callback* apa pun dari layar. |

## 2. Alasan Pemisahan Model, Data, dan Tampilan
1. **Kemudahan Pengujian Unit (`logika_test.dart`):** Validasi judul, pengelolaan daftar tugas, perhitungan jumlah selesai, dan penyaringan `Belum selesai` dapat diuji langsung di memori dalam hitungan milidetik tanpa merender pohon widget Flutter.
2. **Daya Guna Ulang Antarmuka (`PanelTugas`):** Satu komponen tampilan `PanelTugas` dapat dipakai ulang oleh arsitektur MVC maupun MVVM cukup dengan menyuntikkan data dan *callback* aksi yang sesuai.
3. **Pemeliharaan Terisolasi:** Penambahan fitur baru seperti filter `Belum selesai` tidak mengubah `RepositoriTugas` maupun struktur model `Tugas`, melainkan cukup menambahkan properti turunan (`daftarTampil` dan `totalTugas`) pada Kontroler dan ViewModel.

## 3. Verifikasi Pengujian
Seluruh rangkaian pengujian dijalankan melalui `flutter test`:
- `test/smoke_test.dart`: Memastikan navigasi beranda ke layar MVC dan MVVM berjalan normal.
- `test/logika_test.dart`: Memastikan aturan validasi, perubahan status, dan notifikasi pada `KontrolerTugas` dan `ViewModelTugas`.
- `test/layar_test.dart`: Memastikan interaksi pengguna (input valid/tidak valid, centang tugas, dan ringkasan angka) pada `LayarMvc` dan `LayarMvvm`.
- `test/filter_test.dart`: Memastikan tombol filter `Belum selesai` menyaring tampilan daftar tanpa mengubah penghitungan total tugas selesai.