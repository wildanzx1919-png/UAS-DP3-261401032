program soal2;
uses crt;
var

Setoran: array[1..50] of longint;
  n, i: integer;
  Total, Terkecil: longint;
  RataRata: real;

begin
clrscr;
  repeat
    write('Masukkan jumlah setoran (1-50): ');
    readln(N);
  until (N >= 1) and (N <= 50);

  total := 0;
  for i:= 1 to n do 
begin
    write('setoran ke-',i,':');
    readln(setoran[i]);
    total := total + setoran[i];
    
    if i = 1 then 
    terkecil := setoran[i]
    else if setoran [i] < terkecil then
    terkecil := setoran[i];       
end;

ratarata:= total / n;
writeln;
writeln ('===hasil====');
writeln('total setoran :' , total);
writeln('rata rata setoran :', ratarata:0:2);
writeln('setoran terkecil :' ,terkecil);
readln;

end.
