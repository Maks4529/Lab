w = 0.0001:0.001:5;
p = 1i .* w;
% Функція прямого зв'язку
Wsc = (2.*p + 0.5)./(4.*p.^3 + 4.*p.^2 + 4.*p + 1);
% Функція зворотного зв'язку
Wrc = (1 + 20.*p)./(20.*p);
% Еквівалентна передавальна функція
W = Wsc./(1+(Wsc.*Wrc));
% --- 2. РОЗРАХУНОК ХАРАКТЕРИСТИК ДЛЯ ГРАФІКІВ ---
Re = real(W);
Im = imag(W);
A = sqrt(Re.^2 + Im.^2);
phi = angle(W); 
% --- 3. ПОБУДОВА ГРАФІКІВ ---
figure('Name', 'АФЧХ', 'NumberTitle', 'off');
plot(Re, Im, 'LineWidth', 1.5);
title('АФЧХ');
xlabel('Re(\omega)');
ylabel('Im(\omega)');
grid on;
figure('Name', 'АЧХ', 'NumberTitle', 'off');
plot(w, A, 'LineWidth', 1.5);
title('АЧХ');
xlabel('\omega, рад/с');
ylabel('A(\omega)');
grid on;
figure('Name', 'ФЧХ', 'NumberTitle', 'off');
plot(w, phi, 'LineWidth', 1.5);
title('ФЧХ');
xlabel('\omega, рад/с');
ylabel('\phi(\omega), рад');
grid on;
% --- 4. ФОРМУВАННЯ ТАБЛИЦІ ДЛЯ ЗВІТУ ---
w_tab = [0.1, 0.5, 1, 1.5, 2, 2.5, 3, 4, 5]'; 
p_tab = 1i .* w_tab;
% Розрахунок значень для обраних частот
Wsc_tab = (2.*p_tab + 0.5)./(4.*p_tab.^3 + 4.*p_tab.^2 + 4.*p_tab + 1);
Wrc_tab = (1 + 20.*p_tab)./(20.*p_tab);
W_tab = Wsc_tab./(1+(Wsc_tab.*Wrc_tab));
Re_tab = real(W_tab);
Im_tab = imag(W_tab);
A_tab = sqrt(Re_tab.^2 + Im_tab.^2);
phi_tab = angle(W_tab);
% Створення таблиці у Matlab
Frequency_Table = table(w_tab, Re_tab, Im_tab, A_tab, phi_tab, ...
    'VariableNames', {'Omega_w', 'Re_w', 'Im_w', 'Amplitude_A', 'Phase_phi_rad'});
% Виведення таблиці у командне вікно
disp('---------------------------------------------------------');
disp(' ТАБЛИЦЯ ЧАСТОТНИХ ХАРАКТЕРИСТИК (ВАРІАНТ 4) ');
disp('---------------------------------------------------------');
disp(Frequency_Table);
