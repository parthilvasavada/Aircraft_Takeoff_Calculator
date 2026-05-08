% Aircraft Takeoff Performance Calculator
% Version 2 - User Input Based

% ASSUMPTIONS:
% Sea-level standard atmosphere
% Constant engine thrust
% Neglecting aerodynamic drag
% Neglecting rolling resistance
% Straight runway condition

clc;
clear;

disp('AIRCRAFT TAKEOFF PERFORMANCE CALCULATOR')
disp('---------------------------------------')

% USER INPUTS

mass = input('Enter aircraft mass (kg): ');

S = input('Enter wing area S (m^2): ');

CL = input('Enter lift coefficient CL: ');

T = input('Enter engine thrust (N): ');

% CONSTANTS

g = 9.81;

rho = 1.225;

% CALCULATIONS

W = mass * g;

V_to = sqrt((2 * W) / (rho * S * CL));

a = T / mass;

s = (V_to^2) / (2 * a);

% RESULTS

disp(' ')
disp('TAKEOFF RESULTS')
disp('----------------')

fprintf('Aircraft Weight = %.2f N\n', W);

fprintf('Takeoff Speed (kts) = %.2f kts\n', V_to * 1.944) 

fprintf('Takeoff Velocity = %.2f m/s\n', V_to);

fprintf('Acceleration = %.2f m/s^2\n', a);

fprintf('Takeoff Distance = %.2f m\n', s);

