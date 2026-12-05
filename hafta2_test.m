%% HAFTA 2 TESTİ (5 Aralık 2026) - A1-A4 bakmadan, 30 dk
% 1. denemede 4 sorunun hiçbiri tam doğru değildi, 2. denemede 4/4.
% Aşağıdaki "% HATA" notları 1. denemedeki hatalarım, kendime hatırlatma.

%% A1 sorusu: sin ve cos aynı grafikte + subplot
% HATA: plot(x,s,c) yazdım -> plot ikişer çalışır (yatay, dikey).
%       DOĞRUSU: plot(x,s), hold on, plot(x,c), hold off
% HATA: legend(sin_cos_grafigi), xlabel(cos(x)) -> etiket YAZIDIR, tırnak ister.
%       xlabel yatay eksende ne olduğunu söyler (x), cos(x) değil.
%       DOĞRUSU: legend('sin(x)','cos(x)'), xlabel('x (rad)')
% HATA: title, grid on, figure ve subplot'u unuttum.
x = 0:0.1:2*pi;
s = sin(x);
c = cos(x);
plot(x,s)
hold on
plot(x,c)
hold off
title('Sinüs ve kosinüs grafikleri')
xlabel('x (rad)')
ylabel('genlik')
legend('sin(x)', 'cos(x)')
grid on

figure
subplot(2,1,1)
plot(x,s)
title('Sinüs')
xlabel('x (rad)')
ylabel('genlik')
grid on
subplot(2,1,2)
plot(x,c)
title('Kosinüs')
xlabel('x (rad)')
ylabel('genlik')
grid on

%% A2 sorusu: Ax = b sistemi
% 3x3 bir A matrisi ve b vektörü tanımla, Ax = b sistemini çöz.
% A*B ile A.*B arasındaki farkı bir cümleyle açıkla.
% HATA (sessiz): b = rand(3) yazdım -> 3x3 MATRİS üretir, hata vermez ama
%       başka bir şey çözer. DOĞRUSU: b = rand(3,1) (sütun vektörü)
% EKLEDİĞİM: A*x - b ile kontrol, sıfıra çok yakın çıkmalı (1e-16 gibi).
A = rand(3);
b = rand(3,1);
x = A\b
bKontrol = A*x - b
% A*b matris çarpımıdır, A.*b karşılıklı elemanların çarpımıdır.

%% A3 sorusu (for ile): 3'e veya 5'e bölünenlerin toplamı
% HATA: if mod(i,3) && mod(i,7) yazdım. Üç ayrı hata:
%   1) mod KALANI verir. "Bölünüyor mu?" = mod(i,3) == 0
%   2) Soru 5 diyor, 7 yazdım (dikkat).
%   3) "veya" = || (ben "ve" && yazdım)
% HATA: sum(i) yazdım, toplamıyor.
%       DOĞRUSU: TOPLAMA kalıbı -> toplam = 0; döngüde toplam = toplam + i;
toplam = 0;
for i = 1:100
    if mod(i,3)==0 || mod(i,5)==0
        toplam = toplam + i;
    end
end
toplam   % 2418

%% A3 sorusu (döngüsüz)
% HATA: sum(mod(sayi,3) && mod(sayi,7)) yazdım.
%       Vektörde tek | (veya) ve tek & (ve) kullanılır, || ve && değil.
%       DOĞRUSU: önce maske, sonra maskeyle seç, sonra topla.
sayi = 1:100;
Maske = mod(sayi,3)==0 | mod(sayi,5)==0;
sum(sayi(Maske))   % 2418

%% A4 sorusu: c2f fonksiyonunu script'ten çağırma
% HATA: funtion yazdım (function) ve fonksiyonu script'in içine tekrar yazdım.
%       Fonksiyon zaten c2f.m dosyasında. Script'te sadece ÇAĞRILIR,
%       tıpkı sin(30) yazar gibi: adı + girdi.
F = c2f(100)          % 212
F2 = c2f([0 37 -40])  % 32  98.6  -40
