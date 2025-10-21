function dYdt = aquaculture_odes(t, Y, params, us, uw)
% ODE system for Sustainable Aquaculture RAS
% Inputs:
%   t     = current time (not used explicitly, but included for generality)
%   Y     = state vector [O; P; T]
%   params = struct with all parameters
%   us    = scrubber control (0 or 1)
%   uw    = water valve control (0 or 1)

% Unpack state variables
O = Y(1);  % Dissolved Oxygen
P = Y(2);  % pH
T = Y(3);  % Temperature

% Unpack parameters
ka = params.ka;
RO = params.RO;
DO = params.DO;

ks = params.ks;
kb = params.kb;
RP = params.RP;
alpha = params.alpha;

kT = params.kT;
Qm = params.Qm;
kw = params.kw;

Text = params.Text;
Tin  = params.Tin;
B = params.B;

% Nonlinear oxygen saturation function
Osat = 14.6 - 0.4 * T + 0.02 * T^2;  % Example empirical formula

% Differential Equations
dOdt = ka * (Osat - O) - RO * B - DO;
if P > 0
    logP = log(P);
else
    logP = log(1e-6); % fallback to small value if pH gets invalid
end
dPdt = ks * us + kb - RP * B - alpha * logP;
dTdt = -kT * (T - Text)^4 + Qm * B - kw * uw * (T - Tin);

% Output as a column vector
dYdt = [dOdt; dPdt; dTdt];
end
