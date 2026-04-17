% Параметри моделі 4 варіанта (II тип)
a2 = 0.2; a1 = 0.8; a0 = 0; b0 = 1;
dt = 0.05;          % крок по часу
t_end = 10;         % кінцевий час моделювання
t = 0:dt:t_end;
%% 1. Перехідна характеристика (Аналітична vs Чисельна)
% Створення передавальної функції W(p) = 1 / (0.2p^2 + 0.8p)
W2 = tf(b0, [a2 a1 a0]);
[y_exact, t_ex] = step(W2, t);
% Числовий метод Ейлера (рекурентна формула)
% Виведена з ДР: 0.2*(y_i - 2y_{i-1} + y_{i-2})/dt^2 + 0.8*(y_i - y_{i-1})/dt = 1
y_num = zeros(size(t));
for i = 3:length(t)
    y_num(i) = (dt^2 * 1 + y_num(i-1)*(2*a2 + a1*dt) - y_num(i-2)*a2) / (a2 + a1*dt);
end
% Побудова графіка перехідної характеристики
figure('Name', 'Перехідна характеристика II типу');
plot(t_ex, y_exact, 'b-', 'LineWidth', 2); hold on;
plot(t, y_num, 'r--', 'LineWidth', 1.5);
grid on;
title('Порівняння точного та числового розв’язків (II тип)');
xlabel('t, c'); ylabel('y(t)');
legend('Точний розв’язок', 'Метод Ейлера');
%% 2. Частотні характеристики
w = 0.1:0.1:20; % частота (не з 0, бо система інтегруюча)
[mag, phase] = bode(W2, w);
mag = squeeze(mag);
phase = squeeze(phase);
% Графіки АЧХ та ФЧХ
figure('Name', 'АЧХ та ФЧХ II типу');
subplot(2,1,1);
plot(w, mag, 'LineWidth', 1.5); grid on;
title('Амплітудно-частотна характеристика (АЧХ)');
xlabel('\omega, рад/с'); ylabel('A(\omega)');
subplot(2,1,2);
plot(w, phase, 'LineWidth', 1.5); grid on;
title('Фазочастотна характеристика (ФЧХ)');
xlabel('\omega, рад/с'); ylabel('\phi(\omega), град');
% Побудова АФЧХ (Годограф)
figure('Name', 'АФЧХ II типу');
nyquist(W2); grid on;
title('Амплітудно-фазова частотна характеристика (АФЧХ)');
%% 3. Вивід значень для таблиці
T = table(t(1:10:end)', y_exact(1:10:end), y_num(1:10:end)', ...
    'VariableNames', {'Час_t', 'Точний_y', 'Ейлер_y'})
