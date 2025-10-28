void main(){
  int nilai = 90;

  if (nilai >= 90){
    print("nilai A");
  } else if (nilai >= 80){
    print("nilai b");
  } else {
    print("nilai e");
  }

  if(nilai >= 60){
    print("Lulus");
  } else {
    print("tidak lulus");
  }

  print ('Nilai Lulus: ${nilai >= 60 ? "Lulus" : "Tidak Lulus"}');
}