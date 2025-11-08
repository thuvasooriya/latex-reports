%% Define SNR and calculate noise power
% This code depends on the variables generated from task 1
% Make sure to run task1.m before running task2.m

SNR = 10; % Given SNR
power_noise = 1 / (10^(0.1 * SNR)); % Calculate noise power

%% Generate AWGN noise and add it to the sinc pulse
sinc_convolved = conv(sinc_pulse, upsampled_bpsk_vec, 'same'); % Convolve sinc pulse with BPSK signal
noise_vec = (power_noise / 2)^0.5 * randn(1, length(sinc_convolved)); % Generate AWGN noise
sinc_noisy = sinc_convolved + noise_vec; % Add noise to the convolved sinc pulse

%% Plot the noisy sinc pulse
figure;
plot(t, sinc_noisy(1:20001));
title('Sinc Pulses with Noise');
xlabel('Time');
ylabel('Amplitude');
axis([0 30 -2 2]);
grid on;

%% Plot the eye diagram for the noisy sinc pulse
eyediagram(sinc_noisy, sampling_rate * 2);
title('Eye Diagram for Sinc Pulses with Noise');
xlabel('Time');
ylabel('Amplitude');
axis([-0.5 0.5 -2.4 2.2]);
grid on;

%% Add noise to the convolved raised cosine pulse with 0.5 roll-off
rc_roll05_convolved = conv(raised_cosine_pulse_05, upsampled_bpsk_vec, 'same'); % Convolve raised cosine pulse with BPSK signal
rc_05_noisy = rc_roll05_convolved + noise_vec; % Add noise to the convolved raised cosine pulse

%% Plot the noisy raised cosine pulse with 0.5 roll-off
figure;
plot(t, rc_05_noisy(1:20001));
title('Impulse Train Convolved with Raised Cosine of 0.5 Roll-off Pulse with Noise');
xlabel('Time');
ylabel('Amplitude');
axis([0 30 -2 2]);
grid on;

%% Plot the eye diagram for the noisy raised cosine pulse with 0.5 roll-off
eyediagram(rc_05_noisy, sampling_rate * 2);
title('Eye Diagram with Raised Cosine Pulse with 0.5 Roll-off with Noise');
xlabel('Time');
ylabel('Amplitude');
axis([-0.5 0.5 -2.4 2.2]);
grid on;

%% Add noise to the convolved raised cosine pulse with 1 roll-off
rc_roll_convolved = conv(raised_cosine_pulse, upsampled_bpsk_vec, 'same'); % Convolve raised cosine pulse with BPSK signal
rc_noisy = rc_roll_convolved + noise_vec; % Add noise to the convolved raised cosine pulse

%% Plot the noisy raised cosine pulse with 1 roll-off
figure;
plot(t, rc_noisy(1:20001));
title('Impulse Train Convolved with Raised Cosine of 1 Roll-off Pulse with Noise');
xlabel('Time');
ylabel('Amplitude');
axis([0 30 -2 2]);
grid on;

%% Plot the eye diagram for the noisy raised cosine pulse with 1 roll-off
eyediagram(rc_noisy, 2 * sampling_rate);
title('Eye Diagram with Raised Cosine Pulse with 1 Roll-off with Noise');
xlabel('Time');
ylabel('Amplitude');
axis([-0.5 0.5 -2.4 2.2]);
grid on;