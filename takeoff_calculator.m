% Aircraft Takeoff Performance Calculator
% Beginner Aerospace Engineering MATLAB Project

% ASSUMPTIONS:
% Sea-level standard atmosphere
% Constant engine thrust
% Neglecting aerodynamic drag
% Neglecting rolling resistance
% Straight runway condition

clc;
clear;

% INPUT PARAMETERS

mass = 8000;              % Aircraft mass in kg
g = 9.81;                 % Gravity in m/s^2
rho = 1.225;              % Air density at sea level (kg/m^3)

S = 20;                   % Wing area in m^2
CL = 1.5;                 % Lift coefficient

T = 30000;                % Engine thrust in Newtons

% CALCULATIONS

W = mass * g;             % Aircraft weight

V_to = sqrt((2 * W) / (rho * S * CL));

a = T / mass;

s = (V_to^2) / (2 * a);

% OUTPUTS

disp('--- TAKEOFF PERFORMANCE RESULTS ---')

fprintf('Takeoff Velocity (m/s) = %.2f m/s\n', V_to);

fprintf('Takeoff Speed (kts) = %.2f kts\n', V_to * 1.944) 

fprintf('Acceleration = %.2f m/s^2\n', a);

fprintf('Takeoff Distance (m) = %.2f m\n', s);

fprintf('Takeoff Distance (ft) = %.2f ft\n', s * 3.28);
