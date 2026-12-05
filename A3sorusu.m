%1'den 100'e kadar olan sayılardan 3'e veya 5'e bölünenlerin toplamını önce for döngüsüyle, sonra döngüsüz (vektörel) hesapla.
 toplam = 0;
 for i = 1:100
    if mod(i,3)==0 || mod(i,5)==0
         toplam = toplam + i;
    end
 end
 toplam
% Sonda neden toplam yazdığımızı anlamadım tam olarak ayrıca 
% toplam =toplam + i nedemek anlamadım tam olarak.
%%
x=1:100;
sum(x(mod(x,3)==0 | mod(x,5)==0))
    toplam = sum(x(mod(x,3)==0 | mod(x,5)==0))

% Görevde elseif falanda yazıyordu ama nasıl kullanıcağımı anlayamadım
% kullanmadanda oluyor aslında. Ayrıca sum neden kullandık.
%%
x = 1:100;
maske = mod(x,3)==0 | mod(x,5)==0    % 100 tane 0/1: "bu sayı uygun mu?"
uygunlar = x(maske)                   % sadece uygun sayılar: 3 5 6 9 10 12 ...
toplam = sum(uygunlar)                % hepsini topla: 2418
%%