% ====================================================
% Wing Area vs Takeoff Velocity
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

CL = 1.5;

% ----------------------------------------------------
% WING AREA RANGE
% ----------------------------------------------------

S = 15:2:60;

% ----------------------------------------------------
% EMPTY ARRAY
% ----------------------------------------------------

velocity = [];

% ----------------------------------------------------
% LOOP
% ----------------------------------------------------

for i = 1:length(S)

    W = mass * g;

    V_to = sqrt((2 * W) / (rho * S(i) * CL));

    velocity(i) = V_to;

end

% ----------------------------------------------------
% PLOT
% ----------------------------------------------------

figure('Color','white')

plot(S, velocity, 'o-', ...
    'LineWidth', 2, ...
    'MarkerSize', 7)

xlabel('Wing Area (m^2)', ...
    'FontSize', 12, ...
    'FontWeight', 'bold')

ylabel('Takeoff Velocity (m/s)', ...
    'FontSize', 12, ...
    'FontWeight', 'bold')

title('Effect of Wing Area on Takeoff Velocity', ...
    'FontSize', 14, ...
    'FontWeight', 'bold')

grid on

set(gca,'FontSize',12)

saveas(gcf,'images/wingarea_vs_velocity.png')