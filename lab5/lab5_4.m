% Варіант 4 — D-розбиття за параметром k1 (2-й випадок)
a1=10; a2=4; a3=4;
b0=0.5; b1=2; b2=0;
w = -2:0.001:2;
p = 1i.*w;
numerator   = a3.*p.^3 + a2.*p.^2 + a1.*p + 1;
denominator = (b1.*p + b0).*exp(-p);
k1 = -numerator ./ denominator;
Re_k1 = real(k1);
Im_k1 = imag(k1);
figure;
plot(Re_k1, Im_k1, 'b', 'LineWidth', 1.5);
xlabel('Re(k1)');
ylabel('Im(k1)');
title('D-розбиття за параметром k1 (2-й випадок)');
grid on;
xlim([-2 2]);
ylim([-3 3]);
sign_changes = find(diff(sign(Im_k1))); fprintf('Межі стійкості по k1:\n'); for i = 1:length(sign_changes) idx = sign_changes(i); k1_border = Re_k1(idx); fprintf(' k1 = %.4f\n', k1_border); end
