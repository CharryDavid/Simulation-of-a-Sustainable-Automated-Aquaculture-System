% simulate.m — Forward Euler Simulation for Aquaculture RAS

clear; clc;
init;  % Load parameters and initial conditions

% Preallocate solution array
N = length(time);
Y = zeros(3, N);
Y(:,1) = Y0;

% Control signal histories (for plotting if needed)
us_hist = zeros(1, N);   % CO2 scrubber
uw_hist = zeros(1, N);   % Water valve

% PID controller settings
Kp = 0.5;
Ki = 0.01;
Kd = 0.001;

setpoint = 5;          % Desired oxygen level
e_int = 0;             % Integral of error
e_prev = 0;            % Previous error

ka_hist = zeros(1, N); % Track PID output


for k = 1:N-1
    % Get current values
    O = Y(1,k);
    P = Y(2,k);
    T = Y(3,k);

    % Relay control logic
    us = double(P < 6.8);    % CO2 scrubber ON if pH < 6.8
    uw = double(T > 22);     % Water valve ON if Temp > 22°C

    % Store control signals (aligned with state update)
    us_hist(k+1) = us;
    uw_hist(k+1) = uw;


    % PID control for aeration
    error = setpoint - Y(1,k);                % e(t)
    if mod(k,100) == 0
        fprintf('Time: %.1f min | O = %.2f | error = %.2f | PID = %.5f\n', time(k)/60, Y(1,k), error, ka_dynamic);
    end

    e_int = e_int + error * dt;               % Integral term
    e_der = (error - e_prev) / dt;            % Derivative term
    e_prev = error;

    ka_dynamic = Kp * error + Ki * e_int + Kd * e_der;   % PID output
    ka_dynamic = min(max(ka_dynamic, 0), 0.1);  % keep between 0 and 0.1
    ka_hist(k+1) = ka_dynamic;               % Store control signal

    % Override ka in params
    params.ka = ka_dynamic;

    % Call the ODE function with current PID-adjusted ka
    dYdt = aquaculture_odes(time(k), Y(:,k), params, us, uw);


    % Euler step
    Y(:,k+1) = Y(:,k) + dt * dYdt;
end

% Plot results
figure;
subplot(3,1,1);
plot(time/60, Y(1,:), 'b'); ylabel('Oxygen (mg/L)');
title('RAS Simulation Results'); grid on;

subplot(3,1,2);
plot(time/60, Y(2,:), 'g'); ylabel('pH');

subplot(3,1,3);
plot(time/60, Y(3,:), 'r'); ylabel('Temperature (°C)');
xlabel('Time (minutes)');

saveas(gcf, 'state_plot.png');

figure;

subplot(2,1,1);
plot(time/60, us_hist, 'm', 'LineWidth', 1.5);
ylim([-0.1 1.1]);
yticks([0 1]);
yticklabels({'OFF', 'ON'});
ylabel('CO_2 Scrubber (us)');
xlabel('Time (minutes)');
title('Scrubber Control Signal');
grid on;

subplot(2,1,2);
plot(time/60, uw_hist, 'c', 'LineWidth', 1.5);
ylim([-0.1 1.1]);
yticks([0 1]);
yticklabels({'CLOSED', 'OPEN'});
ylabel('Water Valve (uw)');
xlabel('Time (minutes)');
title('Water Valve Control Signal');
grid on;

saveas(gcf, 'relay_control_plot.png'); 

%Plot PID Output
figure;
plot(time/60, ka_hist, 'LineWidth', 1.5);
xlabel('Time (minutes)');
ylabel('Aerator Power (ka)');
title('PID Controller Output for Oxygen');
grid on;

saveas(gcf, 'pid_output_plot.png');


% Water efficiency estimate
freshwater_used = sum(uw_hist) * 1;  % 1 liter per valve opening
recycled_water = (length(time) - sum(uw_hist)) * 1;
water_efficiency = recycled_water / (recycled_water + freshwater_used);

% Energy estimate from ka
aerator_power = (ka_hist / 0.1) * 0.05;  % scale to 0–50W
energy_used_Wh = sum(aerator_power) * dt / 3600;  % convert to kWh
energy_intensity = energy_used_Wh / 10;  % per 10 kg of fish

% Show real water values
fprintf('Recycled Water: %.0f L\n', recycled_water);
fprintf('Freshwater Used: %.0f L\n', freshwater_used);
fprintf('Total Water: %.0f L\n', recycled_water + freshwater_used);


fprintf('Water Efficiency: %.2f%%\n', water_efficiency*100);
fprintf('Energy Intensity: %.4f kWh/kg\n', energy_intensity);


