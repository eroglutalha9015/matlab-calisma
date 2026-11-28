%% MATLAB Onramp ÖZETİ (Türkçe)
% Tüm satırlar yorum (%). Örnekleri denemek için % işaretini silmeden
% Command Window'a kopyalayıp çalıştırabilirsin.

%% Temel yazım
% x = pi          Eşittir (=) ile değişken oluşturup değer verilir.
%                 Sol taraf (x) değişkenin adı, sağ taraf (pi) değeri.
% y = sin(-5)     Fonksiyona girdi parantez içinde verilir.

%% Masaüstü yönetimi
% save data.mat   Çalışma alanındaki (workspace) değişkenleri MAT dosyasına kaydeder.
% load data.mat   MAT dosyasındaki değişkenleri çalışma alanına yükler.
% clear           Çalışma alanındaki tüm değişkenleri siler.
% clc             Command Window'daki yazıları temizler.
% format long     Sayıların ekranda kaç basamakla gösterileceğini değiştirir
%                 (geri dönmek için: format short).

%% Dizi türleri
% 4               skaler (tek sayı)
% [3 5]           satır vektörü (yan yana)
% [1;3]           sütun vektörü (alt alta; ; yeni satır demek)
% [3 4 5; 6 7 8]  matris (2 satır, 3 sütun)

%% Eşit aralıklı vektörler
% 1:4               1'den 4'e, 1'er artarak: 1 2 3 4  (iki nokta operatörü)
% 1:0.5:4           1'den 4'e, 0.5'er artarak: 1 1.5 2 ... 4
% linspace(1,10,5)  1 ile 10 arasında eşit aralıklı 5 sayı üretir.

%% Matris oluşturma
% rand(2)         2x2 kare matris, elemanları 0 ile 1 arasında rastgele.
% zeros(2,3)      2 satır 3 sütunluk, hepsi 0 olan matris.
% ones(2,3)       2 satır 3 sütunluk, hepsi 1 olan matris.
% (eye(3)         3x3 birim matris: köşegen 1, gerisi 0. Onramp özetinde yok, ben ekledim.)

%% Dizilerde indeksleme (eleman seçme)
% A(end,2)        Son satırın 2. sütunundaki eleman.
% A(2,:)          2. satırın tamamı.
% A(1:3,:)        İlk üç satır, tüm sütunlar.
% A(2) = 11       Dizinin 2. elemanını 11 yapar.

%% Dizi işlemleri
% [1 2; 3 4] + 1
% ans =
%      2     3
%      4     5          Her elemana 1 ekler.
%
% [1 1; 1 1]*[2 2; 2 2]
% ans =
%      4     4
%      4     4          Matris çarpımı (satır x sütun).
%
% [1 1; 1 1].*[2 2; 2 2]
% ans =
%      2     2
%      2     2          Eleman eleman çarpım (karşılıklı elemanlar çarpılır).

%% Birden fazla çıktı
% [xrow,xcol] = size(x)   x'in satır sayısını xrow'a, sütun sayısını xcol'a kaydeder.
% [xMax,idx] = max(x)     x'in en büyük değerini ve o değerin yerini (indeksini) verir.

%% Dokümantasyon (yardım)
% doc randi       randi fonksiyonunun yardım sayfasını açar.

%% Grafikler
% plot(x,y,"ro--",LineWidth=5)  Kırmızı (r), kesikli (--) çizgi, daire (o) işaretli,
%                               kalın (LineWidth=5) bir grafik çizer.
% hold on               Sonraki çizgiyi mevcut grafiğin üstüne ekler.
% hold off              Sonraki çizim için yeni grafik açar.
% title("Başlığım")     Grafiğe başlık ekler.
% xlabel("x")
% ylabel("y")           Eksenlere isim ekler.
% legend("a","b","c")   Grafiğe açıklama kutusu (lejant) ekler.

%% Tablolar
% data.HeightYards      data tablosundan HeightYards sütununu çeker.
% data.HeightMeters = data.HeightYards*0.9144
%                       Var olan sütundan yeni bir sütun türetir (yardı metreye çevirir).

%% Mantıksal indeksleme
% [5 10 15] > 12        Her elemanı 12 ile karşılaştırır: 0 0 1 (1 = doğru).
% v1(v1 > 6)            v1'in 6'dan büyük tüm elemanlarını getirir.
% x(x==999) = 1         x'te 999'a eşit olan tüm değerleri 1 yapar.

%% Programlama
% if x > 0.5
%     y = 3
% else
%     y = 4
% end
%                       x 0.5'ten büyükse y = 3, değilse y = 4 olur.
%
% for c = 1:3
%     disp(c)
% end
%                       Sayaç (c) sırayla 1, 2 ve 3 değerlerini alır.
%                       Döngünün içi her turda c'nin değerini ekrana yazar.
