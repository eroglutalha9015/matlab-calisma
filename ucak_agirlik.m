%savaşan iha için kafamdan ağrılık uydurcam ve bunları yazdırmayı denicem
bos_agirlik=6;
batarya=1.5;
yuk=0.8;
toplam_agirlik=bos_agirlik+batarya+yuk;
yuk_yuzdesi=yuk/toplam_agirlik*100; 
g=9.81; %m/s^2
agirlik_N = toplam_agirlik * g; %N
fprintf("toplam kalkış ağrılığı: %.2f N\n",agirlik_N)
fprintf("yükün yüzdesi: %%%.2f\n",yuk_yuzdesi)
