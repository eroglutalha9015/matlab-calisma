%% IF ve FOR ALIŞTIRMALARI (1 Aralık 2026)
% 8 alıştırma, kolaydan zora. Hepsini bir günde yapmak zorunda değilsin:
% bugün 1-4, yarın 5-8 gibi bölebilirsin. Her bölümü Ctrl+Enter ile çalıştır.
%
% ===================== KAFADA KURMA YÖNTEMİ ===========================
% Kodu kafanda kuramıyorsan sorun kodda değil, adımlardadır. Her alıştırmada:
%   1) ÖNCE TÜRKÇE YAZ: Ne yapılacağını % ile cümle cümle yaz.
%      Örnek: "1'den 10'a kadar her sayı için: sayı çiftse toplama ekle"
%   2) ELLE İZLE: İlk 3 turu kağıtta tablo yap (i kaç, koşul doğru mu,
%      değişken ne oldu). Geçen hafta toplam = toplam + i tablosu gibi.
%   3) KODA ÇEVİR: Her Türkçe cümle genelde tek bir satır koda karşılık gelir.
%
% Türkçe -> MATLAB sözlüğü:
%   "her ... için"           ->  for i = baslangic:bitis  ...  end
%   "eğer ... ise"           ->  if kosul  ...  end
%   "değilse, eğer ... ise"  ->  elseif kosul
%   "hiçbiri değilse"        ->  else
%   "... olduğu sürece"      ->  while kosul  ...  end
%   "ve" / "veya"            ->  &&  /  ||    (tek sayı karşılaştırırken)
%   "eşit mi?"               ->  ==   (tek = atama yapar!)
%   "bölünüyor mu?"          ->  mod(sayi, bolen) == 0
%
% 4 hazır KALIP (neredeyse her döngü bunlardan biridir):
%   TOPLAMA:  toplam = 0;   döngüde:  toplam = toplam + deger;
%   SAYMA:    sayac = 0;    döngüde:  sayac = sayac + 1;
%   EN BÜYÜK: enb = ilk;    döngüde:  if deger > enb, enb = deger; end
%   VEKTÖRE YAZMA: v = zeros(1,N);  döngüde:  v(i) = ...;
% ======================================================================

%% ALIŞTIRMA 1 (tam rehberli): Saymayı izle
% 1'den 5'e kadar her sayıyı ve karesini yazdır.
% Çıktı:  1 sayısının karesi 1
%         2 sayısının karesi 4 ...
% Bu kodu olduğu gibi çalıştır, sonra 5'i 10 yap, sonra 1:5 yerine 2:2:10 dene.
for i = 2:2:10
    fprintf("%d sayısının karesi %d\n", i, i^2)
end
% SORU (cevabı yorum olarak yaz): 2:2:10 yazınca i hangi değerleri aldı?
% 2:2:10 yapınca sden başlayarak 2şer artarak 10a kadar gtiti ve karelerini
% aldı.
%% ALIŞTIRMA 2 (iskelet): TOPLAMA kalıbı
% 1'den 50'ye kadar ÇİFT sayıların toplamını bul.
% Türkçesi: "toplamı 0 yap. 1'den 50'ye her sayı için: sayı çiftse toplama ekle."
toplam = 0;
for i = 1:50
    if mod(i,2)==0
        toplam = toplam + i
    end
end
toplam
% BEKLENEN: 650

%% ALIŞTIRMA 3: SAYMA kalıbı
% 1'den 100'e kadar 7'ye bölünen KAÇ sayı var? (toplamları değil, adetleri)
% Önce Türkçesini % ile yaz, sonra kodu yaz. Alıştırma 2'ye çok benziyor,
% tek fark: eklediğin şey i değil, 1.

% (Türkçe adımlar) 1den yüzde kadar her i için 7ye bölünenlerin sayısı
% kaçtır.

sayac=0
for i= 1:100
    if mod(i,7)==0
        sayac = sayac + 1
    end
end


% BEKLENEN: 14 yaptım la!

%% ALIŞTIRMA 4: if / elseif / else
% Batarya yüzdesine göre durum yazdır:
%   80 ve üstü          -> "Batarya dolu"
%   30 ile 80 arası     -> "Batarya normal"
%   30'un altı          -> "Batarya düşük, eve dön!"
% batarya = 95 ile yaz, sonra 50 ve 12 ile dene. Üç farklı mesaj görmelisin.
% İPUCU: MATLAB yukarıdan aşağı bakar, ilk doğru olanı çalıştırır.
% Bu yüzden elseif'te "30 ile 80 arası" yazmana gerek yok, "30 ve üstü" yeter. Neden?
%batarya 80in üstünde ise batarya dolu 30la 80 arasındaysa normal ve
%altındaysa düşük soruna gelcek olursak 30 ve üstü dememiz yeter çünkü
%80inde üstündeyse zaten ilk koşulu okur değilse normal koşulunu okur başka
%şansı yok.

batarya = 1;
if batarya >= 80
    fprintf("batarya dolu")
elseif   batarya < 80 && batarya >= 30
    fprintf("batarya normal")
else 
    fprintf("Batarya düşük, eve dön!")
end

   



%% ALIŞTIRMA 5: for + if birlikte
% Uçuş boyunca her dakika ölçülen batarya değerleri:
bataryalar = [100 85 70 55 40 25 10];
% Her dakika için Alıştırma 4'teki durumu yazdır. Çıktı şöyle olmalı:
%   Dakika 1: %100 - Batarya dolu
%   Dakika 2: %85 - Batarya dolu
%   Dakika 3: %70 - Batarya normal ...
% İPUCU: for k = 1:length(bataryalar), döngünün içinde b = bataryalar(k);
% Sonra Alıştırma 4'ün if'ini b ile kullan.
% (fprintf'te % işareti için %% yazıldığını hatırla)
% bataryanın 1den 7ye kadar her dakikası için 100 ise dolu 85 ise dolu 70
% ise normal 55 ise normal gibi

% (kod)
for i = 1:length(bataryalar)
    b = bataryalar(i);
    if b >= 80
        fprintf("batarya dolu \n")
    elseif b>=30
         fprintf("batarya normal \n")
    else 
        fprintf("batarya düşük,eve git! \n")
    end
end
%%
% ikinci varyant
dusuk_sayisi=0
for i= 1:length(bataryalar)
    b = bataryalar(i);
    if b>=80
        durum="batarya dolu";
    elseif b>=30
        durum="batarya normal";
    else
        durum="batarya düşük";
        dusuk_sayisi=dusuk_sayisi + 1;
    end
    fprintf("dakika %d: %%%d - %s\n",i,b,durum)
end
% % işareti boşul için . d işareti dakika sayısını. %% yğzde işareti . 
% s işareti yazı için ve \n de alt satıa geçsin diyue

       




%% ALIŞTIRMA 6: VEKTÖRE YAZMA kalıbı (önceki elemanı kullanma)
% Bir İHA t=0'da yerde (0 m). Her saniye 12 m tırmanıyor. 10 saniye uçuyor.
% Her saniyedeki irtifayı h vektörüne yaz (11 eleman: t=0,1,...,10).
% Türkçesi: "h'yi 11 sıfırla aç. 2. elemandan 11. elemana kadar her k için:
%            h(k) = bir önceki irtifa + 12"
h = zeros(1,11);
for k= 2:11
    h(k)= h(k-1)+12;
end
h
t=0:10;
plot(t,h)
xlabel("zaman")
ylabel("yükseklik")
% (kod: for k = 2:11 ...)

% Sonra t = 0:10 ile plot(t, h) çiz, eksenleri etiketle.
% BEKLENEN: h = 0 12 24 ... 120
% SORU: Döngü neden 1'den değil 2'den başladı? (yorum olarak cevapla)
% çünkü 1den başlasada 0 oludpu için bir önemi yoktu ve 0-1 olucağından
% hata verirdi matlab.

%% ALIŞTIRMA 7: EN BÜYÜK kalıbı (max KULLANMADAN)
hizlar = [12 18 7 25 16 9];   % m/s
% max fonksiyonu kullanmadan en büyük hızı ve kaçıncı ölçüm olduğunu bul.
% Türkçesi: "en büyük şimdilik ilk eleman olsun, yeri 1 olsun.
%            2. elemandan sona kadar her k için: bu eleman en büyükten büyükse,
%            en büyüğü ve yerini güncelle."
enb = hizlar(1);
yer=1;
for i=2:length(hizlar)
    if hizlar(i) > enb
        enb = hizlar(i);
        yer = i;
    end
end
enb
yer
[max,yeri]= max(hizlar)



% Sonra [m, yer] = max(hizlar) ile kendi sonucunu karşılaştır.
% BEKLENEN: 25 m/s, 4. ölçüm

%% ALIŞTIRMA 8 (bonus): while döngüsü
% Depoda 10 L yakıt var, İHA dakikada 0.7 L yakıyor.
% Yakıt bir dakikalık uçuşa yetmeyene kadar uçuyor. Kaç tam dakika uçar,
% depoda ne kadar yakıt kalır?
% Türkçesi: "dakika = 0. yakıt 0.7'den fazla ya da eşit OLDUĞU SÜRECE:
%            yakıttan 0.7 düş, dakikayı 1 artır."
% for'dan farkı: kaç tur döneceğini önceden bilmiyoruz, koşul belirliyor.
yakit = 10;
dakika = 0;
while yakit>=0.7;
    yakit = yakit - 0.7;
    dakika= dakika + 1;
end
fprintf("İHA %d dakika uçtu, depoda %.2f L kaldı\n", dakika, yakit)
% BEKLENEN: 14 dakika, 0.20 L

%% BİTİNCE
% Kaydet ve bana yaz. Hangi alıştırmada takıldığını da söyle,
% o kalıp için birkaç alıştırma daha hazırlarım.
% while ile ilgili ilk defa alıştırma yaptım enterasmış bide while ı hep böyle saydırmamız mılazım zamanını anlamadım tam ayrıca 6 ile 7.
% alışırmalarda zorlandım 
