% Варіант 4 — D-розбиття за параметром k (1-й випадок)
a1=10; a2=4; a3=4;
b0=0.5; b1=2; b2=0;
T=50;
w = -2:0.001:2;
p = 1i.*w;
% Чисельник і знаменник виразу для k
numerator   = (b1.*p + b0).*exp(-p) + a3.*T.*p.^4 + a2.*T.*p.^3 + a1.*T.*p.^2 + T.*p;
denominator = (b1.*T.*p.^2 + b0.*T.*p).*exp(-p);
k = -numerator ./ denominator;
Re_k = real(k);
Im_k = imag(k);
figure;
plot(Re_k, Im_k, 'b', 'LineWidth', 1.5);
xlabel('Re(k)');
ylabel('Im(k)');
title('D-розбиття за параметром k (1-й випадок)');
grid on;
xlim([-2 2]);
ylim([-3 3]);
sign_changes = find(diff(sign(Im_k))); fprintf('Межі стійкості по k:\n'); for i = 1:length(sign_changes) idx = sign_changes(i); k_border = Re_k(idx); fprintf(' k = %.4f\n', k_border); end
