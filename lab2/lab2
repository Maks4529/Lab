%% --- Частотні характеристики
w = 0.001:0.001:5;
p = 1i * w;
W1 = 1.4 ./ (16 .* p + 1);
W2 = 0.4;
W3 = 0.4;
W4 = 0.4 ./ (24 .* p + 1);

% формула структури
W = (W1 - W2) .* W3 .* W4; 

Re_W = real(W);
Im_W = imag(W);
A = abs(W);
phi_deg = unwrap(angle(W)) * 180 / pi;

%% --- Графіки
figure('Name', 'АФЧХ'); plot(Re_W, Im_W, 'LineWidth', 1.5); grid on;
title('АФЧХ'); xlabel('Re(\omega)'); ylabel('Im(\omega)');

figure('Name', 'АЧХ'); plot(w, A, 'r', 'LineWidth', 1.5); grid on;
title('АЧХ'); xlabel('\omega'); ylabel('A(\omega)');

figure('Name', 'ФЧХ'); plot(w, phi_deg, 'g', 'LineWidth', 1.5); grid on;
title('ФЧХ'); xlabel('\omega'); ylabel('\phi(\omega), град');
