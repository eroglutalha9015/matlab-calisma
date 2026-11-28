% Testteki A2'yi çöz: 3x3 A ve b tanımla, x = A\b ile çöz, A*x ile kontrol et. 
% A*B ile A.*B'yi iki küçük matriste dene ve farkı kendi cümlenle yorum satırına (%) yaz.
% 3x3 bir A matrisi ve b vektörü tanımla, Ax = b sistemini çöz. A*B ile A.*B arasındaki farkı bir cümleyle açıkla.
A = [1,2,;4,5,;7,8,]
b = rand(3,1);
x = A\b;
bKontrol = A*x;
%şimdi A matrisi ve b vektörü oluşturma işini anladım klasik cebir
%yöntemleri zaten o yüzden ama ben x = A/b yi anlamadım normalde A*x = b
%değil mi yani x= b/A olması gerekmiyor mu ve kontrol ne işe yaradı onu
%anlamadım tam olarak neden yaptık yani.
B=[1,2,3;4,5,6];
y=A*B;
z = A.*B;
% A*B matris çarpımı oluyor anladığım kadarıyla ama A.*B ise direk
% karşılıklı denk gelen elemanların çarpımı olarak yazılıyor.
% matris boyutları eşit ise A.*B kullanılarbilir çünkü karşılıklı denk
% elemanların çarpılması gerekiyor.
%%
C = [1 2 3; 4 5 6];   % 2x3
v = [10 20 30];       % 1x3
C.*v
%%