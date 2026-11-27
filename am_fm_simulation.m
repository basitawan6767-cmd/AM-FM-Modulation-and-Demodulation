%% AM and FM Modulation and Demodulation
% Author: Your Name
% Description:
% Generates a message and carrier, performs AM/FM modulation and
% demodulation, compares recovered signals, and plots frequency spectra.
%
% Requirement: MATLAB with Signal Processing Toolbox (hilbert function).

clc;
clear;
close all;

%% 1. Simulation Parameters
Am = 1;                 % Message amplitude (V)
Ac = 1;                 % Carrier amplitude (V)
fm = 100;               % Message frequency (Hz)
fc = 1000;              % Carrier frequency (Hz)
fs = 100000;            % Sampling frequency (Hz)
duration = 0.05;        % Simulation duration (s)
mu = 0.7;               % AM modulation index (0 < mu <= 1)
beta = 5;               % FM modulation index

t = 0:1/fs:duration-1/fs;
N = length(t);

%% 2. Generate Message and Carrier
message = Am*cos(2*pi*fm*t);
carrier = Ac*cos(2*pi*fc*t);

%% 3. AM Modulation
am_signal = Ac*(1 + mu*message/Am).*cos(2*pi*fc*t);

%% 4. FM Modulation
% For a sinusoidal message: beta = frequency_deviation / fm.
% kf is in Hz/V. The cumulative sum approximates the message integral.
kf = beta*fm/Am;
message_integral = cumsum(message)/fs;
fm_signal = Ac*cos(2*pi*fc*t + 2*pi*kf*message_integral);

%% 5. AM Demodulation: Envelope Detection
am_analytic = hilbert(am_signal);
am_envelope = abs(am_analytic);
am_recovered = (am_envelope/Ac - 1)*Am/mu;

%% 6. FM Demodulation: Differentiate Instantaneous Phase
fm_analytic = hilbert(fm_signal);
fm_phase = unwrap(angle(fm_analytic));
instantaneous_frequency = [diff(fm_phase)*fs/(2*pi), NaN];

% Recover the message from instantaneous frequency.
fm_recovered = (instantaneous_frequency - fc)/kf;

% Replace the final undefined derivative sample and smooth small numerical
% fluctuations caused by discrete-time differentiation.
fm_recovered(end) = fm_recovered(end-1);
fm_recovered = smoothdata(fm_recovered, 'movmean', 15);

%% 7. Calculate Recovery Errors
am_mse = mean((message - am_recovered).^2);
fm_mse = mean((message - fm_recovered).^2);

fprintf('\n========== SIMULATION RESULTS ==========\n');
fprintf('AM modulation index       : %.2f\n', mu);
fprintf('FM modulation index       : %.2f\n', beta);
fprintf('AM mean square error      : %.8f\n', am_mse);
fprintf('FM mean square error      : %.8f\n', fm_mse);
fprintf('========================================\n');

%% 8. Plot Message and Carrier
figure('Name','Message and Carrier','Color','w');

subplot(2,1,1);
plot(t, message, 'LineWidth', 1.4);
title('Original Message Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');
grid on;

subplot(2,1,2);
plot(t, carrier, 'LineWidth', 1.1);
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');
grid on;

%% 9. AM Modulation and Demodulation
figure('Name','AM Modulation and Demodulation','Color','w');

subplot(3,1,1);
plot(t, message, 'LineWidth', 1.4);
title('Original Message Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');
grid on;

subplot(3,1,2);
plot(t, am_signal, 'LineWidth', 1.0);
title('AM Modulated Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');
grid on;

subplot(3,1,3);
plot(t, message, 'b', 'LineWidth', 1.4);
hold on;
plot(t, am_recovered, 'r--', 'LineWidth', 1.2);
title('AM Demodulation: Original vs Recovered');
xlabel('Time (s)');
ylabel('Amplitude (V)');
legend('Original Message','Recovered Message');
grid on;

%% 10. FM Modulation and Demodulation
figure('Name','FM Modulation and Demodulation','Color','w');

subplot(3,1,1);
plot(t, message, 'LineWidth', 1.4);
title('Original Message Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');
grid on;

subplot(3,1,2);
plot(t, fm_signal, 'LineWidth', 1.0);
title('FM Modulated Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');
grid on;

subplot(3,1,3);
plot(t, message, 'b', 'LineWidth', 1.4);
hold on;
plot(t, fm_recovered, 'r--', 'LineWidth', 1.2);
title('FM Demodulation: Original vs Recovered');
xlabel('Time (s)');
ylabel('Amplitude (V)');
legend('Original Message','Recovered Message');
grid on;

%% 11. One-Sided Frequency Spectra
% Frequency axis and one-sided magnitude spectrum.
frequency = (0:floor(N/2))*(fs/N);

message_fft = abs(fft(message)/N);
am_fft = abs(fft(am_signal)/N);
fm_fft = abs(fft(fm_signal)/N);

message_spectrum = message_fft(1:floor(N/2)+1);
am_spectrum = am_fft(1:floor(N/2)+1);
fm_spectrum = fm_fft(1:floor(N/2)+1);

% Double positive-frequency bins, excluding DC and Nyquist (if present).
if rem(N,2) == 0
    message_spectrum(2:end-1) = 2*message_spectrum(2:end-1);
    am_spectrum(2:end-1) = 2*am_spectrum(2:end-1);
    fm_spectrum(2:end-1) = 2*fm_spectrum(2:end-1);
else
    message_spectrum(2:end) = 2*message_spectrum(2:end);
    am_spectrum(2:end) = 2*am_spectrum(2:end);
    fm_spectrum(2:end) = 2*fm_spectrum(2:end);
end

figure('Name','Frequency Spectrum Analysis','Color','w');

subplot(3,1,1);
plot(frequency, message_spectrum, 'LineWidth', 1.2);
title('Message Signal Frequency Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0 3000]);
grid on;

subplot(3,1,2);
plot(frequency, am_spectrum, 'LineWidth', 1.2);
title('AM Signal Frequency Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0 3000]);
grid on;

subplot(3,1,3);
plot(frequency, fm_spectrum, 'LineWidth', 1.2);
title('FM Signal Frequency Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0 3000]);
grid on;

disp('AM and FM simulation completed successfully.');
