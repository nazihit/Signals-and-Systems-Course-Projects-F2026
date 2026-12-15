% Plot sine and cosine over one period
close all;
clc;

t = linspace(0, 2*pi, 1000);
figure;
plot(t, sin(t), 'b-');
hold on;
plot(t, cos(t), 'r--');
xlabel('Time (s)');
ylabel('Function value');
title('Sin and Cos functions');
legend('Sin', 'Cos');
xlim([0 2*pi]);
ylim([-1.4 1.4]);
hold off;
