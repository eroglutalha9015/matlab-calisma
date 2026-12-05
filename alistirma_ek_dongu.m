%% EK DÖNGÜ ALIŞTIRMALARI (2 Aralık 2026)
% 6 ve 7'de zorlandığın iki kalıp + while. 5 alıştırma, ~45 dk.
% Her birinde önce Türkçesini % ile yaz, sonra ilk 3 turu kağıtta izle,
% sonra koda çevir. Bitince "kontrol et" yaz.
%
% HATIRLATMA - iki kalıbın iskeleti:
%   ÖNCEKİ ELEMAN:  v = zeros(1,N);  v(1) = baslangic;
%                   for k = 2:N
%                       v(k) = v(k-1) ... ;   % bir öncekinden hesapla
%                   end
%   EN BÜYÜK/KÜÇÜK: enb = v(1);  yer = 1;
%                   for k = 2:length(v)
%                       if v(k) > enb          % en küçük için <
%                           enb = v(k);  yer = k;
%                       end
%                   end

%% EK 1: ÖNCEKİ ELEMAN - alçalış
% İHA 200 m'de. Her saniye 15 m alçalıyor. 8 saniye boyunca irtifayı
% h vektörüne yaz (9 eleman: t = 0..8). Sonra plot(t, h) çiz.
% Fark: başlangıç 0 değil, yani h(1)'i sen ayarlamalısın!

% h(1) 200 ve her saniye için 15 m alçalıyo 8sn boyunca 

h=zeros(1,9)
h(1)=200;
h(8)=120;
for k= 2:9
    h(k)= h(k-1) - 15;
end
h
t=0:8;
figure
plot(t,h)
%plot farklı çıkıyor onu çözemedim.

% BEKLENEN: 200 185 170 155 140 125 110 95 80

%% EK 2: ÖNCEKİ ELEMAN - yüzdeyle azalma (çarpma ile)
% Depoda 20 L yakıt var. Her dakika kalan yakıtın %10'u harcanıyor
% (yani her dakika yakıt 0.9 ile çarpılıyor). 6 dakikayı y vektörüne yaz.
% İPUCU: "+ 12" yerine bu sefer "* 0.9" var. Başka hiçbir şey değişmiyor.

l=zeros(1,7)
l(1)=20;
for y=2:7
    l(y)= l(y-1)*0.9;
end
l
t=0:6


% BEKLENEN: 20.00 18.00 16.20 14.58 13.12 11.81 10.63
% (7 eleman: dakika 0..6. Kaç elemanlı zeros açman gerektiğine dikkat!)

%% EK 3: EN KÜÇÜK kalıbı (min KULLANMADAN)
sicakliklar = [15 9 12 -3 4 -1 7];   % derece C, irtifa arttıkça ölçüldü
% En düşük sıcaklığı ve kaçıncı ölçüm olduğunu bul.
% 7. alıştırmadan tek fark: > yerine <, değişken adı enk (en küçük).

enk= sicakliklar(1);
yer=1;
for i= 1:length(sicakliklar)
    if sicakliklar(i) < enk
        enk = sicakliklar(i);
        yer = i;
    end
end
yer 
fprintf("en düşük sıcaklık : %2d \n",enk)


    

% Sonra [m, y] = min(sicakliklar) ile karşılaştır.
% DİKKAT: sonucu max veya min adında değişkene YAZMA! (bkz. alıştırma 7 notu)
% BEKLENEN: -3 derece, 4. ölçüm

%% EK 4: EN BÜYÜK + EŞİK (iki kalıp birlikte)
irtifa = [0 40 95 130 150 145 110 60 20];   % m, her 10 saniyede bir
% a) En yüksek irtifayı ve kaçıncı ölçüm olduğunu döngüyle bul.
% b) Aynı döngünün içinde, 100 m'nin ÜSTÜNDE kaç ölçüm olduğunu da say
%    (SAYMA kalıbı: sayac = 0; ... sayac = sayac + 1;).
%    Yani tek for, içinde İKİ ayrı if olacak.
% c) fprintf ile yazdır: "En yüksek: 150 m (5. ölçüm), 100 m üstü: 4 ölçüm"

enb= irtifa(1);
sayac=0
yer=1;
for i = 2:length(irtifa)
    if enb < irtifa(i);
        enb = irtifa(i);
        yer=i;
    end
    if i > 100
        sayac = sayac + 1
    end
end
yer 
fprintf("en büyük eleman : %d \n",enb)
fprintf ("100den büyük kaç eleman var: %d \n",sayac) % sayaç 0 çıkıyor hep onu çözemedim.

%% EK 5: WHILE - hedefe kadar tırmanma
% İHA 0 m'den başlıyor, her saniye 12 m tırmanıyor.
% 100 m'ye ULAŞANA veya GEÇENE kadar kaç saniye geçer, o anki irtifa kaç?
% Türkçesi: "h = 0, t = 0. h 100'den KÜÇÜK olduğu sürece: h'ye 12 ekle,
%            t'yi 1 artır."
% Soru: Bunu neden for ile yazmak zor? (yorum olarak cevapla)

saniye=0; % s
h=0; % m
while 100 > h;
    h= h + 12;
    saniye = saniye + 1;
end
saniye
h

% bunu for ile yazmak istesek 1den 100e kadar her saniye için yüksekliği
% kontrol ettirip ona 12 m eklemek lazımdı buda uzun olurdu 100 defa
% dönmesi.
% BEKLENEN: 9 saniye, 108 m
