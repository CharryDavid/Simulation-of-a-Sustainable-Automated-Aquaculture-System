% init.m — Clean version of parameter initialization for Aquaculture RAS

% -----------------------------
% Simulation Setup
% -----------------------------
dt = 10;               % Time step (seconds)
t_final = 3600;        % Total simulation time (1 hour)
time = 0:dt:t_final;   % Time vector

% -----------------------------
% Initial Conditions
% -----------------------------
O0 = 6;                % Initial dissolved oxygen (mg/L)
P0 = 7.2;              % Initial pH
T0 = 21;               % Initial temperature (°C)
Y0 = [O0; P0; T0];     % Initial state vector

% -----------------------------
% Environmental Conditions
% -----------------------------
Text = 20;             % Ambient temperature (°C)
Tin = 18;              % Freshwater input temperature (°C)

% -----------------------------
% Fish Parameters
% -----------------------------
B = 10;                % Fish biomass (kg)

% -----------------------------
% Oxygen Dynamics Parameters
% -----------------------------
ka = 0.03;             % Aeration transfer coefficient
RO = 0.02;             % Fish respiration rate (mg/L/s per kg)
DO = 0.005;            % Biofilter oxygen demand (mg/L/s)

% -----------------------------
% pH Dynamics Parameters
% -----------------------------
ks = 0.04;             % CO2 scrubbing coefficient
kb = 0.01;             % Biofilter alkalinity input
RP = 0.03;             % CO2 excretion rate per kg
alpha = 0.5;           % Buffer capacity coefficient

% -----------------------------
% Temperature Dynamics Parameters
% -----------------------------
kT = 0.0005;           % Heat loss coefficient
Qm = 0.01;             % Metabolic heat per kg
kw = 0.1;              % Cooling coefficient by water intake

% -----------------------------
% Parameter Struct
% -----------------------------
params = struct( ...
    'ka', ka, 'RO', RO, 'DO', DO, ...
    'ks', ks, 'kb', kb, 'RP', RP, 'alpha', alpha, ...
    'kT', kT, 'Qm', Qm, 'kw', kw, ...
    'Text', Text, 'Tin', Tin, 'B', B ...
);
