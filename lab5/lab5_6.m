a1=10; a2=4; a3=4;
b0=0.5; b1=2; b2=0;

k1_min    = -2.00;
k1_max    =  2.71;
k1_stable =  1.0;   % початкове значення варіанту, потрапляє в діапазон

w = 0:0.001:5;
p = 1i.*w;
W1 = (b1.*p + b0).*exp(-p)./(a3.*p.^3 + a2.*p.^2 + a1.*p + 1);

% --- Стійка система ---
figure;
plot(real(W1.*k1_stable), imag(W1.*k1_stable), 'b', 'LineWidth', 1.5);
hold on; plot(-1,0,'ro','MarkerSize',8,'MarkerFaceColor','r');
title(['Годограф Найквіста — стійка система, k1 = ' num2str(k1_stable)]);
xlabel('Re'); ylabel('Im'); grid on;

% --- Межа k1_min ---
figure;
plot(real(W1.*k1_min), imag(W1.*k1_min), 'b', 'LineWidth', 1.5);
hold on; plot(-1,0,'ro','MarkerSize',8,'MarkerFaceColor','r');
title(['Годограф Найквіста — межа стійкості, k1 = ' num2str(k1_min)]);
xlabel('Re'); ylabel('Im'); grid on;

% --- Межа k1_max ---
figure;
plot(real(W1.*k1_max), imag(W1.*k1_max), 'b', 'LineWidth', 1.5);
hold on; plot(-1,0,'ro','MarkerSize',8,'MarkerFaceColor','r');
title(['Годограф Найквіста — межа стійкості, k1 = ' num2str(k1_max)]);
xlabel('Re'); ylabel('Im'); grid on;