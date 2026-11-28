%% TEST A1 - sin ve cos grafiği (Gün 4, 26 Kasım 2026)
% Görev: x = 0:0.1:2*pi için sin ve cos aynı grafikte, xlabel, ylabel,
% title, legend, grid on. Sonra subplot ile ikisini alt alta ayrı grafiklere böl.
%
% ÖZET - bu dosyada ne yaptık:
% 1) x'e 0 ile 2*pi arasında, 0.1 adımlı bir VEKTÖR atadık (tek sayı değil,
%    yaklaşık 63 sayı). Kontrol: length(x)
% 2) sin(x) ve cos(x) bu 63 sayının hepsini TEK SEFERDE hesapladı, döngü
%    gerekmedi. Buna "vektörel hesap" denir, MATLAB'ın en güçlü yanı.
% 3) plot(x, y): ilk girdi yatay eksen, ikinci girdi dikey eksen. MATLAB
%    aynı sıradaki elemanları nokta yapıp birleştirir, bu yüzden x ve y
%    aynı uzunlukta olmalı.
%    DİKKAT: plot(sin, cos) yazarsan yatayda sin, dikeyde cos olur ve
%    çember çıkar (çünkü sin^2 + cos^2 = 1). İkisini de x'e göre çizmeliyiz.
% 4) hold on: ikinci plot normalde öncekini siler. hold on "üstüne çiz"
%    demek. İş bitince hold off ile kapatılır.
% 5) figure: yeni grafik penceresi açar. Olmasa subplot'lar ilk grafiğin
%    üstüne çizilirdi.
% 6) subplot(satır, sütun, kaçıncı): pencereyi ızgaraya böler.
%    subplot(2,1,1) = 2 satır 1 sütun, 1. kutu (üst). subplot(2,1,2) = alt.
%    Yan yana için subplot(1,2,1) ve subplot(1,2,2).
%
% İKİ TÜR "İSİM" VAR, KARIŞTIRMA:
% - Değişkene isim:  sinvalues = sin(x);   (= ile atama)
% - Grafiğe yazı:    title('...'), xlabel('...'), ylabel('...'), legend(...)
%   Bunlar FONKSİYON, araya = konmaz.
% - ylabel = ('...') yazarsan ylabel adında değişken oluşur ve fonksiyon
%   bozulur. Düzeltmek için Command Window'a: clear ylabel
% - Genel kural: fonksiyon adıyla (sum, max, plot, ylabel...) değişken açma.
%
% ETİKET KURALI: eksen etiketi o eksende NE olduğunu söyler.
% Hangi eğrinin hangisi olduğunu legend söyler.

%% 1. kısım: sin ve cos aynı grafikte
x = 0:0.1:2*pi;            % 0'dan 2*pi'ye 0.1 adımlı vektör
sinvalues = sin(x);        % x'in her elemanının sinüsü
cosvalues = cos(x);        % x'in her elemanının kosinüsü

plot(x, sinvalues)         % yatay: x, dikey: sin(x)
hold on                    % sonraki çizimi bu grafiğin üstüne ekle
plot(x, cosvalues);        % yatay: x, dikey: cos(x)
hold off                   % üstüne çizme modunu kapat

xlabel('rad(x)');          % yatay eksenin adı (x, radyan)
ylabel('genlik');          % dikey eksenin adı (sin ve cos değerleri)
title('sin(x) ve cos(x)'); % grafiğin başlığı
legend('sin(x)', 'cos(x)');% hangi çizgi hangisi; sıra plot sırasıyla aynı
grid on;                   % arka plana ızgara çizgileri

%% 2. kısım: subplot ile alt alta iki ayrı grafik
figure;                    % yeni pencere aç

subplot(2,1,1);            % 2 satır 1 sütun ızgara, 1. (üst) kutu
plot(x, sinvalues);
xlabel('x')
ylabel('sin(x)')
title('sin(x)');
grid on

subplot(2,1,2);            % aynı ızgara, 2. (alt) kutu
plot(x, cosvalues);
xlabel('x');
ylabel('cos(x)');
title('cos(x)');
grid on;

% Grafiği resim olarak kaydetmek istersen (Cumartesi ödevi için):
 exportgraphics(gcf, 'A1_subplot.png')   % gcf = şu an açık olan pencere
