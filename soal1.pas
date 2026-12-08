program soal1;
uses crt;

var
 
 n, i, total : integer;

begin
clrscr;

repeat 
   write('masukkan nilai 1 - 100:');
   readln(n);
until (n >= 1) and (n <= 100);

i := 1;
total := 0;
write ('deretan : ');

 while i <= do
  begin
    if (i mod 2 <> 0) or (i mod 4 = 0) then
    begin
      i := i + 1;
      continue;
    end;

write(i);
    total := total + i;
    i := i + 1;
  end;
  writeln;
  writeln('Total: ', total);
  readln;
end.

