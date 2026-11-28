%% GÜN 2 NOTLARI - MATLAB Onramp ikinci yarı (24 Kasım 2026)
% Bu dosya hem not hem çalışan kod. Her %% bölümü ayrı çalışır:
% imleci bölümün içine koy, Ctrl+Enter'a bas ("Run Section").
% Satır başındaki % işareti = yorum, MATLAB bu satırları çalıştırmaz.

%% 1) Fonksiyon çağırma ve birden fazla çıktı
% fonksiyonAdı(girdi) -> sonuç döner. Birden fazla çıktı için [ ] kullan.
v = [3 9 4 7];
enBuyuk = max(v)            % sadece en büyük değer: 9
[deger, yer] = max(v)       % değer 9, yeri (indeksi) 2
[satir, sutun] = size(rand(4,6))   % 4 ve 6
[~, sutun] = size(rand(4,6))       % ~ = "bu çıktıyı istemiyorum"

%% 2) Yardım almak
% help max     -> Command Window'da kısa açıklama
% doc max      -> tam dokümantasyon sayfası, örnekleriyle
% Bir fonksiyonun adını bilmiyorsan doc'un arama kutusuna Türkçe değil
% İngilizce yaz: örn. "average" -> mean bulunur.

%% 3) Grafik çizme
x = 0:0.1:2*pi;
y1 = sin(x);
y2 = cos(x);
plot(x, y1, "b-")           % b = mavi, - = düz çizgi
hold on                     % sonraki çizimi aynı grafiğe ekle
plot(x, y2, "r--o")         % r = kırmızı, -- = kesikli, o = daire işaret
hold off                    % bundan sonraki plot yeni grafik açar
xlabel("x (rad)")
ylabel("genlik")
title("sin ve cos")
legend("sin", "cos")
grid on
% Renkler: r g b k(siyah) m c y   Çizgi: - -- : -.   İşaret: o * . x s d
% plot(y) tek girdiyle çizilirse x ekseni 1,2,3,... (eleman sırası) olur.

%% 4) Veri içe aktarma ve tablolar
% Gerçekte: T = readtable("dosya.csv");   (tırnaklar kapalı olmalı!)
% Burada dosya olmadan küçük bir tablo kuruyoruz:
Element = ["H"; "He"; "Li"; "Be"];
Kutle   = [1.008; 4.003; 6.94; 9.012];
T = table(Element, Kutle)
T.Kutle                     % nokta ile tablonun bir sütununa ulaşılır
ortalama = mean(T.Kutle)
T.Kutle2 = T.Kutle * 2      % tabloya yeni sütun ekleme
% Tablodan sayı matrisine geçmek için: A = T.Kutle  veya table2array(T(:,2))

%% 5) Mantıksal diziler (karşılaştırma)
v = [5 12 8 20 3];
buyukMu = v > 7             % [0 1 1 1 0]  1 = doğru, 0 = yanlış
v(v > 7)                    % mantıksal indeksleme: 7'den büyükleri getir -> 12 8 20
v(v > 7) = 0                % 7'den büyükleri 0 yap
% Karşılaştırmalar: ==  ~=  <  >  <=  >=
% = atama yapar, == karşılaştırır. Karıştırma!
% Birleştirme: & (ve), | (veya)
w = [1 4 6 9 12];
w(w > 3 & w < 10)           % 4 6 9
w(w < 2 | w > 10)           % 1 12
sum(w > 5)                  % kaç tanesi 5'ten büyük: 3 (doğruları sayar)

%% 6) if / else - karar verme
irtifa = 120;
if irtifa > 100
    disp("Yüksek: alçal")
elseif irtifa < 50
    disp("Alçak: tırman")
else
    disp("İrtifa uygun")
end
% Her if bir "end" ile kapanır.

%% 7) for döngüsü - tekrar
toplam = 0;
for i = 1:5                 % i sırayla 1,2,3,4,5 olur
    toplam = toplam + i;
end
toplam                      % 15
% Döngü içinde vektöre eleman yazma:
kareler = zeros(1,5);       % önce yer aç (daha hızlı)
for i = 1:5
    kareler(i) = i^2;
end
kareler                     % 1 4 9 16 25
% Not: MATLAB'da çoğu işi döngüsüz de yapabilirsin: (1:5).^2

%% HATIRLATMA - sık yapılan hatalar
% * ile .*  : * matris çarpımı, .* eleman eleman çarpım (^ ve .^ de aynı)
% ( ) ile [ ] : ( ) indeks/fonksiyon girdisi, [ ] vektör kurma ve çoklu çıktı
% Tırnak: "metin" kapatılmazsa hata verir
% Satır sonuna ; koyarsan sonuç ekrana yazılmaz
% İndeksler 1'den başlar, 0'dan değil. Son eleman x(end), sondan bir önceki x(end-1)
