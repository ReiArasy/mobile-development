import 'dart:ffi';

int perkalian(int a, int b){
  return a * b;
}

int pertambahan(int a, int b){
  return a + b;
}

void main(){
  List<dynamic> data = [1, "Ayam", true];
  List<String> data2 = ["Iwak", "Ayam", "Goreng"];
  Set<String> data3 = {"Iwak", "Ayam", "Goreng"};
  Set<String> data4 = {"Iwakk", "Lele", "Penyet", "Ayam"};

  var gabunganBuah = data3.union(data4);
  var irisanBuah = data3.intersection(data4);
  var bedaBuah = data3.difference(data4);

  for (var i = 0; i < data.length; i++){
    print(data[i]);
  }

  for (var i = 0; i < data.length; i++){
    print(data2[i]);
  }

  // gabungan
  print("Gabungan Buah : $gabunganBuah");

  // intersection
  print("Irisan Buah : $irisanBuah");

  // beda
  print("Beda Buah : $bedaBuah");

  print("==============");

  int hasil = perkalian(2, 10);
  int hasil2 = pertambahan(10, 12);
  print(hasil);
  print(hasil2);
  print(hasil + hasil2);
  print('$hasil + $hasil2');
}