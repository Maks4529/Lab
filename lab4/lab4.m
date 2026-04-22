% --- 1. Початкова система ---
disp('--- ПОЧАТКОВА СИСТЕМА ---');
k = [1 5 10 14 5 7]; % Коефіцієнти
p = roots(k);
disp('Корені (полюси) початкової системи:');
disp(p);

% Побудова годографа Михайлова для початкової системи
w = 0:0.01:10;
p_w = 1i * w;
W_mikh = k(1)*p_w.^5 + k(2)*p_w.^4 + k(3)*p_w.^3 + k(4)*p_w.^2 + k(5)*p_w + k(6);
figure('Name', 'Годограф Михайлова (Нестійка)');
plot(real(W_mikh), imag(W_mikh), 'LineWidth', 1.5);
grid on; hold on;
plot(0, 0, 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
title('Годограф Михайлова (Початкова нестійка система)');
xlabel('Re'); ylabel('Im');

% Побудова перехідної характеристики
W_sys = tf([4], k);
figure('Name', 'Перехідна характеристика');
step(W_sys);
title('Перехідна характеристика h(t) нестійкої системи');
grid on;

% --- 2. Виведення на границю стійкості ---
disp('--- СИСТЕМА НА МЕЖІ СТІЙКОСТІ ---');
% Знаходимо корені з додатною дійсною частиною і обнуляємо її
p_new = p;
idx_unstable = find(real(p) > 0);
p_new(idx_unstable) = 1i * imag(p(idx_unstable));

disp('Нові змінені корені:');
disp(p_new);

% Перемножуємо корені щоб знайти нові коефіцієнти рівняння
k_new = poly(p_new);
disp('Нові коефіцієнти характеристичного рівняння:');
disp(k_new);

% Побудова годографа Михайлова для нової системи
W_mikh_new = k_new(1)*p_w.^5 + k_new(2)*p_w.^4 + k_new(3)*p_w.^3 + k_new(4)*p_w.^2 + k_new(5)*p_w + k_new(6);
figure('Name', 'Годограф Михайлова (На межі стійкості)');
plot(real(W_mikh_new), imag(W_mikh_new), 'LineWidth', 1.5);
grid on; hold on;
plot(0, 0, 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
title('Годограф Михайлова (Система на межі стійкості)');
xlabel('Re'); ylabel('Im');
