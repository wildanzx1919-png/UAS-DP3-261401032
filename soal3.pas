program Soal3;
uses crt;

var
  Nama: string;
  Saldo, Bunga: longint;
  
function HitungBunga(saldo: longint): longint;
begin
  if saldo >= 1000000 then
    HitungBunga := saldo * 5 div 100
  else
    HitungBunga := saldo * 2 div 100;
end;

procedure TampilSaldoAkhir(nama: string;
  saldo, bunga: longint);
var
  Akhir: longint;
begin
  Akhir := saldo + bunga;

  writeln;
  writeln('=== HASIL TABUNGAN ===');
  writeln('Nama        : ', nama);
  writeln('Saldo awal  : ', saldo);
  writeln('Bunga       : ', bunga);
  writeln('Saldo akhir : ', Akhir);
end;


begin
clrscr;
  write('Masukkan nama: ');
  readln(Nama);

  write('Masukkan saldo: ');
  readln(Saldo);
  Bunga := HitungBunga(Saldo);
  TampilSaldoAkhir(Nama, Saldo, Bunga);

  readln;
end.

