
A=[1 1 1;-0.2 0.2 0;-0.15 -0.15 0.3]
b=[33;0.4;0]
T=A\b;
bKontrol= A*T-b ;
fprintf("Motor 1: %.2f N\n", T(1))
fprintf("Motor 2: %.2f N\n", T(2))
fprintf("Motor 3: %.2f N\n", T(3))


b_yeni=[45;0.4;0]
T_yeni=A\b_yeni;
bKontrol_yeni= A*T_yeni-b_yeni ;
Fark =T_yeni-T
fprintf("Motor 1: %.2f N\n", T_yeni(1))
fprintf("Motor 2: %.2f N\n", T_yeni(2))
fprintf("Motor 3: %.2f N\n", T_yeni(3))

%roll denklemi sonucu 0.4 değilde 0 olsaydı T1 ile T2 eşit çıkmış olurdu.