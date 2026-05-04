a1=10; a2=4; a3=4;
b0=0.5; b1=2; b2=0;
T=50;

k_min    = -2.04;
k_max    =  2.71;
k_stable =  1.0;   % початкове значення варіанту, потрапляє в діапазон

w = 0:0.001:5;
p = 1i.*w;
W1 = (b1.*p + b0).*exp(-p)./(a3.*p.^3 + a2.*p.^2 + a1.*p + 1);

% --- Стійка система ---
figure;
W = W1.*(k_stable + 1./(T.*p));
plot(real(W), imag(W), 'b', 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
title(['Годограф Найквіста — стійка система, k = ' num2str(k_stable)]);
xlabel('Re'); ylabel('Im'); grid on;

% --- Межа k_min ---
figure;
W = W1.*(k_min + 1./(T.*p));
plot(real(W), imag(W), 'b', 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
title(['Годограф Найквіста — межа стійкості, k = ' num2str(k_min)]);
xlabel('Re'); ylabel('Im'); grid on;

% --- Межа k_max ---
figure;
W = W1.*(k_max + 1./(T.*p));
plot(real(W), imag(W), 'b', 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
title(['Годограф Найквіста — межа стійкості, k = ' num2str(k_max)]);
xlabel('Re'); ylabel('Im'); grid on;