% Варіант 4 — Годограф Найквіста, 2-й випадок (k1=1)
a1=10; a2=4; a3=4;
b0=0.5; b1=2; b2=0;
k1=1;
w = 0:0.001:3;
p = 1i.*w;
W = (b2.*p.^2 + b1.*p + b0).*exp(-p)./(a3.*p.^3 + a2.*p.^2 + a1.*p + 1) .* k1;
Re = real(W);
Im = imag(W);
figure;
plot(Re, Im, 'b', 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
xlabel('Re');
ylabel('Im');
title('Годограф Найквіста (2-й випадок, k1=1)');
grid on;
legend('Годограф', 'Точка (-1; j0)');
