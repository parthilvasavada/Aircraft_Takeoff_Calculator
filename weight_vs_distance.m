% Weight vs Takeoff Distance Analysis

% ASSUMPTIONS:
% Sea-level standard atmosphere
% Constant engine thrust
% Neglecting aerodynamic drag
% Neglecting rolling resistance
% Straight runway condition

clc;
clear;

% CONSTANTS

g = 9.81;
rho = 1.225;

S = 30;
CL = 2;
T = 30000;

% AIRCRAFT MASS RANGE

mass = 4000:1000:12000;

% EMPTY ARRAY FOR DISTANCE

distance = [];

% LOOP

for i = 1:length(mass)

    W = mass(i) * g;

    V_to = sqrt((2 * W) / (rho * S * CL));

    a = T / mass(i);

    s = (V_to^2) / (2 * a);

    distance(i) = s;

end

% ----------------------------------------------------
% PLOT
% ----------------------------------------------------

figure('Color','white')

plot(mass, distance, 'o-', ...
    'LineWidth', 2, ...
    'MarkerSize', 7)

xlabel('Aircraft Mass (kg)', ...
    'FontSize', 12, ...
    'FontWeight', 'bold')

ylabel('Takeoff Distance (m)', ...
    'FontSize', 12, ...
    'FontWeight', 'bold')

title('Effect of Aircraft Mass on Takeoff Distance', ...
    'FontSize', 14, ...
    'FontWeight', 'bold')

grid on

set(gca,'FontSize',12)

saveas(gcf,'images/weight_vs_distance.png')