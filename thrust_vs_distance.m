% ====================================================
% Thrust vs Takeoff Distance
% Aerospace Engineering MATLAB Project
% ====================================================

% ASSUMPTIONS:
% Sea-level standard atmosphere
% Constant engine thrust
% Neglecting aerodynamic drag
% Neglecting rolling resistance
% Straight runway condition

clc;
clear;

% ----------------------------------------------------
% CONSTANTS
% ----------------------------------------------------

g = 9.81;

rho = 1.225;

mass = 6000;

S = 30;

CL = 1.5;

% ----------------------------------------------------
% THRUST RANGE
% ----------------------------------------------------

T = 10000:2000:50000;

% ----------------------------------------------------
% EMPTY ARRAY
% ----------------------------------------------------

distance = [];

% ----------------------------------------------------
% LOOP
% ----------------------------------------------------

for i = 1:length(T)

    W = mass * g;

    V_to = sqrt((2 * W) / (rho * S * CL));

    a = T(i) / mass;

    s = (V_to^2) / (2 * a);

    distance(i) = s;

end

% ----------------------------------------------------
% PLOT
% ----------------------------------------------------

figure('Color','white')

plot(T, distance, 'o-', ...
    'LineWidth', 2, ...
    'MarkerSize', 7)

xlabel('Engine Thrust (N)', ...
    'FontSize', 12, ...
    'FontWeight', 'bold')

ylabel('Takeoff Distance (m)', ...
    'FontSize', 12, ...
    'FontWeight', 'bold')

title('Effect of Engine Thrust on Takeoff Distance', ...
    'FontSize', 14, ...
    'FontWeight', 'bold')

grid on

set(gca,'FontSize',12)

saveas(gcf,'images/thrust_vs_distance.png')
