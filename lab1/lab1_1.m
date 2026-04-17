% Параметри моделі (I тип)
a2 = 0.2; a1 = 0.7; a0 = 0.3; b0 = 1;
dt = 0.1; t_end = 20; t = 0:dt:t_end;
%% 1. Перехідна характеристика
% Передавальна функція
W1 = tf(b0, [a2 a1 a0]);
[y_exact, t_ex] = step(W1, t);
% Числовий метод Ейлера
% Рекурентна формула
y_num = zeros(size(t));
for i = 3:length(t)
    y_num(i) = (dt^2*b0 + y_num(i-1)*(2*a2 + a1*dt) - y_num(i-2)*a2) / (a2 + a1*dt + a0*dt^2);
end
figure;
plot(t_ex, y_exact, 'b-', 'LineWidth', 1.5); hold on;
plot(t, y_num, 'r--', 'LineWidth', 1.5);
grid on; title('Перехідна характеристика (I тип)');
xlabel('t, c'); ylabel('y(t)');
legend('Точний розв''язок', 'Метод Ейлера');
%% 2. Частотні характеристики (АФЧХ, АЧХ, ФЧХ)
w = 0:0.05:10;
[mag, phase] = bode(W1, w);
mag = squeeze(mag); phase = squeeze(phase);
% АЧХ
figure;
subplot(2,1,1); plot(w, mag, 'LineWidth', 1.5);
grid on; title('АЧХ (I тип)'); xlabel('\omega'); ylabel('A(\omega)');
% ФЧХ
subplot(2,1,2); plot(w, phase, 'LineWidth', 1.5);
grid on; title('ФЧХ (I тип)'); xlabel('\omega'); ylabel('\phi(\omega)');
% АФЧХ (Годограф)
figure;
nyquist(W1); grid on;
title('АФЧХ (Годограф) - I тип');
