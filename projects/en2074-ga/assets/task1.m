%% BPSK Modulation and Pulse Shaping

% Clear workspace, close figures, and clear command window
clear;
close all;
clc;

%% Initialization

% Sampling frequency
sampling_rate = 100;

% Number of transmitted bits
num_bits = 1000;

% Time vector
time_vec = 0:1/sampling_rate:999/sampling_rate;
t = -sampling_rate:1/sampling_rate:sampling_rate;

%% BPSK Generation

% Generate random binary sequence and convert to bipolar (+1/-1)
bpsk_sequence = 2 * (rand(1, num_bits) > 0.5) - 1;

% Plot BPSK impulse train
figure;
stem(time_vec, bpsk_sequence(1:1000));
xlabel('Time');
ylabel('Amplitude');
title('BPSK Impulse Train');
axis([0 1 -2 2]);
grid on;

%% Sinc Pulse Generation

% Sinc function
sinc_pulse = sinc(t);

% Plot sinc pulse
figure;
plot(t, sinc_pulse);
title('Sinc Pulse');
xlabel('Time');
ylabel('Amplitude');
axis([-10 10 -1 1.2]);
grid on;

%% Upsampling BPSK

% Upsample BPSK sequence to match sampling rate
upsampled_bpsk = [bpsk_sequence; zeros(sampling_rate - 1, length(bpsk_sequence))];
upsampled_bpsk_vec = upsampled_bpsk(:).';

% Plot upsampled BPSK impulse train
figure;
stem(time_vec, upsampled_bpsk_vec(1:1000));
xlabel('Time');
ylabel('Amplitude');
title('Upsampled BPSK Impulse Train');
axis([0 5 -1.2 1.2]);
grid on;

%% Pulse Shaping - Sinc Pulse

% Convolve sinc pulse with upsampled BPSK sequence
sinc_modulated = conv(sinc_pulse, upsampled_bpsk_vec, 'same');

% Plot sinc-modulated signal
figure;
plot(t, sinc_modulated);
title('Sinc-Modulated Signal');
xlabel('Time');
ylabel('Amplitude');
axis([0 30 -2 2]);
grid on;

% Plot eye diagram for sinc-modulated signal
eyediagram(sinc_modulated, 2 * sampling_rate);
title('Eye Diagram - Sinc Pulse');
xlabel('Time');
ylabel('Amplitude');
axis([-0.5 0.5 -2.4 2.2]);
grid on;

%% Pulse Shaping - Raised Cosine (Roll-off = 0.5)

% Roll-off factor
roll_off = 0.5;

% Raised cosine pulse shape
cos_num = cos(roll_off * pi * t);
cos_den = 1 - (2 * roll_off * t) .^ 2;
cos_den_zero = abs(cos_den) < 1e-10;
raised_cosine = cos_num ./ cos_den;
raised_cosine(cos_den_zero) = pi / 4;
raised_cosine_pulse = sinc_pulse .* raised_cosine;

% Plot raised cosine pulse
figure;
plot(t, raised_cosine_pulse);
title('Raised Cosine Pulse (Roll-off = 0.5)');
xlabel('Time');
ylabel('Amplitude');
axis([-10 10 -1 1.2]);
grid on;

% Convolve raised cosine pulse with upsampled BPSK sequence
raised_cosine_modulated = conv(raised_cosine_pulse, upsampled_bpsk_vec, 'same');

% Plot raised cosine-modulated signal
figure;
plot(t, raised_cosine_modulated);
title('Raised Cosine-Modulated Signal (Roll-off = 0.5)');
xlabel('Time');
ylabel('Amplitude');
axis([0 30 -2 2]);
grid on;

% Plot eye diagram for raised cosine-modulated signal
eyediagram(raised_cosine_modulated, 2 * sampling_rate);
title('Eye Diagram - Raised Cosine Pulse (Roll-off = 0.5)');
xlabel('Time');
ylabel('Amplitude');
axis([-0.5 0.5 -2.4 2.2]);
grid on;

%% Pulse Shaping - Raised Cosine (Roll-off = 1.0)

% Roll-off factor
roll_off = 1.0;

% Raised cosine pulse shape
cos_num = cos(roll_off * pi * t);
cos_den = 1 - (2 * roll_off * t) .^ 2;
cos_den_zero = abs(cos_den) < 1e-10;
raised_cosine = cos_num ./ cos_den;
raised_cosine(cos_den_zero) = pi / 4;
raised_cosine_pulse = sinc_pulse .* raised_cosine;

% Plot raised cosine pulse
figure;
plot(t, raised_cosine_pulse);
title('Raised Cosine Pulse (Roll-off = 1.0)');
xlabel('Time');
ylabel('Amplitude');
axis([-10 10 -1 1.2]);
grid on;

% Convolve raised cosine pulse with upsampled BPSK sequence
raised_cosine_modulated = conv(raised_cosine_pulse, upsampled_bpsk_vec, 'same');

% Plot raised cosine-modulated signal
figure;
plot(t, raised_cosine_modulated);
title('Raised Cosine-Modulated Signal (Roll-off = 1.0)');
xlabel('Time');
ylabel('Amplitude');
axis([0 30 -2 2]);
grid on;

% Plot eye diagram for raised cosine-modulated signal
eyediagram(raised_cosine_modulated, 2 * sampling_rate);
title('Eye Diagram - Raised Cosine Pulse (Roll-off = 1.0)');
xlabel('Time');
ylabel('Amplitude');
axis([-0.5 0.5 -2.4 2.2]);
grid on;