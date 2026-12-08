
program SimulasiATM;
uses crt;
label
  MenuUtama; 

const
  SaldoAwal = 500000;
  MaksRiwayat = 100; 

type

  TTransaksi = record
    Jumlah: longint; 
    tipe : string;
  end;


  TRiwayat = array[1..MaksRiwayat] of TTransaksi;

var
   Pilihan: integer;

  Saldo: longint;

  Jumlah: longint;

  BanyakRiwayat: integer;


  Riwayat: TRiwayat;


procedure CatatTransaksi(Jenis: string; Nominal: longint);
begin
  if BanyakRiwayat < MaksRiwayat then
  begin
    BanyakRiwayat := BanyakRiwayat + 1;

    Riwayat[BanyakRiwayat].Tipe := Jenis;

    Riwayat[BanyakRiwayat].Jumlah := Nominal;

  end
  else
    writeln('Peringatan: Riwayat transaksi sudah penuh.');
end;


procedure TampilRiwayat;
var
  i: integer;
begin
  writeln;
  writeln('===== RIWAYAT TRANSAKSI =====');

  if BanyakRiwayat = 0 then
    writeln('Belum ada transaksi.')
  else
  begin
    for i := 1 to BanyakRiwayat do
    begin
      writeln(i, '. ', Riwayat[i].Tipe,
        ' : Rp', Riwayat[i].Jumlah);
    end;
  end;
end;


begin

  Saldo := SaldoAwal;


  BanyakRiwayat := 0;


  writeln('============================');
  writeln('       SELAMAT DATANG       ');
  writeln('         ATM PASCAL         ');
  writeln('============================');



    MenuUtama:

    writeln;
    writeln('======= MENU ATM =======');
    writeln('1. Cek Saldo');
    writeln('2. Setor Uang');
    writeln('3. Tarik Uang');
    writeln('4. Keluar');
    writeln('========================');

    write('Pilih menu: ');
    readln(Pilihan);

    case Pilihan of

      1:
      begin
        writeln;
        writeln('Saldo Anda: Rp', Saldo);
      end;
      2:
      begin
        write('masukkan jumlah setor: Rp');
        readln(Jumlah);

        if Jumlah > 0 then
        begin
          Saldo := Saldo + Jumlah;

          CatatTransaksi('Setor', Jumlah);

          writeln('Setor berhasil!');
          writeln('Saldo sekarang: Rp', Saldo);
        end
        else
          writeln('Jumlah setor harus lebih dari 0!');
      end;

      3:
      begin
        write('Masukkan jumlah tarik: Rp');
        readln(Jumlah);

        if Jumlah <= 0 then
          writeln('Jumlah penarikan tidak valid!')

        else if Jumlah mod 50000 <> 0 then
          writeln('Penarikan harus kelipatan Rp50.000!')

        else if Jumlah > 2500000 then
          writeln('Maksimal penarikan Rp2.500.000!')

       
        else if Saldo - Jumlah < 50000 then
          writeln('Saldo tidak mencukupi!')

        else
        begin
          Saldo := Saldo - Jumlah;

          CatatTransaksi('Tarik', Jumlah);

          writeln('Penarikan berhasil!');
          writeln('Sisa saldo: Rp', Saldo);
        end;
      end;
    
      4:
      begin
        writeln;
        writeln('Terima kasih telah menggunakan ATM.');
        TampilRiwayat;
      end;

      else
      begin
        writeln('Pilihan menu tidak valid!');
        goto MenuUtama;
      end;

    end;
    if Pilihan <> 4 then
      goto MenuUtama;

  end.


