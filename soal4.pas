program Soal4;
uses crt;

type
  TNasabah = record
    NoRek: string;
    Nama: string;
    SaldoAwal: longint;
    Setoran: longint;
    SaldoAkhir: longint;
  end;

  var 
  nasabah : array [1..30] of Tnasabah;
  n,i : integer;
  totalsaldo: longint;

  begin
  clrscr;
  repeat
    write('Masukkan jumlah nasabah 1-30: ');
    readln(n);
  until (n >= 1) and (n <= 30);

  TotalSaldo := 0;

  for i := 1 to n do
  begin
     writeln;
    writeln('Data Nasabah ke-', i);

    write('Nomor rekening: ');
    readln(Nasabah[i].NoRek);

    write('Nama nasabah: ');
    readln(Nasabah[i].Nama);

    write('Saldo awal: ');
    readln(Nasabah[i].SaldoAwal);

    write('Setoran: ');
    readln(Nasabah[i].Setoran);

    Nasabah[i].SaldoAkhir :=
      Nasabah[i].SaldoAwal + Nasabah[i].Setoran;

    TotalSaldo := TotalSaldo + Nasabah[i].SaldoAkhir;
  end;

  writeln;
  writeln('====rekapitulasi nsabaah====');
  for i := 1 to n do
  begin

    writeln('Nasabah ke-', i);
    writeln('No Rekening : ', Nasabah[i].NoRek);
    writeln('Nama        : ', Nasabah[i].Nama);
    writeln('Saldo Awal  : ', Nasabah[i].SaldoAwal);
    writeln('Setoran     : ', Nasabah[i].Setoran);
    writeln('Saldo Akhir : ', Nasabah[i].SaldoAkhir);
  end;
  writeln;
  writeln('===================================');
  writeln('Total saldo seluruh nasabah: ', TotalSaldo);
  readln;
end.
    