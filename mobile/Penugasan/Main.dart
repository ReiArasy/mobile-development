  import 'dart:io';

  class Mahasiswa {
    String nim;
    String nama;
    String jurusan;

    Mahasiswa(this.nim, this.nama, this.jurusan);
  }

  void tambahMahasiswa(List<Mahasiswa> daftar){
    stdout.write("Masukkan NIM:");
    String nim = stdin.readLineSync()!;
    stdout.write("Masukkan Nama:");
    String nama = stdin.readLineSync()!;
    stdout.write("Masukkan Jurusan:");
    String jurusan = stdin.readLineSync()!;

    daftar.add(Mahasiswa(nim,nama,jurusan));
    print("mahasiswa berhasil di add!\n");
  }

  void tampilkanMahasiswa(List<Mahasiswa> daftar){
    if (daftar.isEmpty){
      print("Belum ada Data Mahasiswa\n");
    } else {
      print("== Daftar Mahasiswa ==");
      for(var m in daftar){
        print("NIM: ${m.nim} | Nama: ${m.nama} | Jurusan: ${m.jurusan}");
      }
      print("");
    }
  }

  void cariMahasiswa(List<Mahasiswa> daftar){
    stdout.write("Masukkan NIM yang dicari:");
    String nim = stdin.readLineSync()!;

    for (var m in daftar){
      if (m.nim == nim){
        print("Mahasiswa Ditemukan!");
        print("NIM: ${m.nim} | Nama: ${m.nama} | Jurusan: ${m.jurusan}\n");
        return;
      }
    }
    print("Mahasiswa dengan Nim $nim tidak ketemu.\n");
  }

  void hapusMahasiswa(List<Mahasiswa> daftar){
    stdout.write("Masukkan NIM yang mau dihapus:");
    String nim = stdin.readLineSync()!;

    for(var m in daftar){
      if (m.nim == nim){
        daftar.remove(m);
        print("Mahasiswa dengan NIM $nim berhasil di delete.\n");
        return;
      }
    }
    print("Mahasiswa dengan NIM $nim tidak ketemu.\n");
  }

  void main(){
    List<Mahasiswa> daftarMahasiswa = [];

    while (true) {
      print("== Sistem data Mahasiswa ==");
      print("1. Tambah Mahasiswa");
      print("2. Tampilkan Mahasiswa");
      print("3. Cari Mahasiswa (Berdasarkan NIM)");
      print("4. Hapus Mahasiswa");
      print("5. Keluar");
      stdout.write("Pilih menu (1-5): ");
      String? input = stdin.readLineSync();
      
      switch (input){
        case '1':
          tambahMahasiswa(daftarMahasiswa);
          break;
        case '2':
          tampilkanMahasiswa(daftarMahasiswa);
          break;
        case '3':
          cariMahasiswa(daftarMahasiswa);
          break;
        case '4':
          hapusMahasiswa(daftarMahasiswa);
          break;
        case '5':
          print("Anda Telah Keluar, Terima kasih telah menggunakan program ini.");
          return;
        default:
          print("Pilihan tidak valid, silakan coba lagi.");
          break;
      }
    }
  }