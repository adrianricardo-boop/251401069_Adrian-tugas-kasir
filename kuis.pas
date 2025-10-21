program kasir;
uses wincrt;

var 
  Minyak, Beras, Gula, Kecap, Telur, pembelian, total : LongInt;
  jlhminyak, jlhberas, jlhgula, jlhkecap, jlhtelur : integer;
  pajak : real;
  alatpembayaran, member : string;

begin

  writeln ('Daftar barang dan harganya');
  writeln ('minyak = Rp 20000');
  writeln ('beras  = Rp 25000');
  writeln ('gula   = Rp 18000');
  writeln ('kecap  = Rp 15000');
  writeln ('telur  = Rp 3000');

  write('Jumlah Minyak yang dibeli : '); 
  readln(jlhminyak);
  write('Jumlah beras yang dibeli : ');
   readln(jlhberas);
  write('jumlah gula yang dibeli : '); 
  readln(jlhgula);
  write('jumlah kecap yang dibeli : '); 
  readln(jlhkecap);
  write('jumlah telur yang dibeli : '); 
  readln(jlhtelur);

  pembelian := (jlhminyak*20000) + (jlhberas*25000) + (jlhgula*18000) + (jlhkecap*15000) + (jlhtelur*3000);

  write('Apakah kamu member? (ya/tidak): ');
  readln(member);

  if (member = 'ya') then
    pajak := 0
  else
    pajak := pembelian * 0.1;

  total := pembelian + round(pajak);

  if pembelian > 200000 then
    total := total - 15000;

  write('Kamu pakai alat pembayaran apa? (qris/debit/tunai): ');
  readln(alatpembayaran);

  if alatpembayaran = 'qris' then
    total := total - 10000
  else if alatpembayaran = 'debit' then
    total := total - 15000
  else if alatpembayaran = 'tunai' then
    total := total - 5000;

  writeln;
  writeln('Total belanja: Rp', pembelian);
  writeln('Total akhir setelah diskon: Rp', total);
  writeln ('Status member:', member);
  writeln ('jenis metode pembayaran: ', alatpembayaran);


  readln;
end.