%% Simulation Parameters
clear;
close all;
clc;

num_bits = 1e6; % Number of bits or symbols
snr_range = 0:10; % Multiple Eb/N0 values
modulation_order = 4; % Modulation order (M = 4 for QPSK)

%% Transmitter
% preallocation for speed optimization
bit_errors = zeros(modulation_order, length(snr_range));
for snr_idx = 1:length(snr_range)
   % Generate random bits with equal probability of 0 and 1
   bits = rand(1, num_bits) > 0.5;
   
   % BPSK modulation (0 -> -1, 1 -> 1)
   bpsk_symbols = 2 * bits - 1;
   
   %% Channel Model (Multipath Channel)
   num_taps = 3; % Number of channel taps
   channel_taps = [0.3 0.9 0.4]; % Channel tap values
   channel_output = conv(bpsk_symbols, channel_taps);
   
   % Add White Gaussian Noise
   noise = 1/sqrt(2) * (randn(1, num_bits + length(channel_taps) - 1) + ...
       1j * randn(1, num_bits + length(channel_taps) - 1)); % Complex white Gaussian noise with 0 dB variance
   received_signal = channel_output + 10^(-snr_range(snr_idx)/20) * noise; % Add noise with appropriate SNR
   
   %% Receiver (Zero-Forcing Equalizer)
   
   for equalizer_length = 1:modulation_order
       n = length(channel_taps);
       diagon_matrix = toeplitz([channel_taps(2:end) zeros(1, 2*equalizer_length+1-n+1)], ...
                                 [channel_taps(2:-1:1) zeros(1, 2*equalizer_length+1-n+1)]);
       d = zeros(1, 2*equalizer_length+1);
       d(equalizer_length+1) = 1;
       equalizer_coeffs = (d/diagon_matrix);
       
       % Matched filter
       filtered_signal = conv(received_signal, equalizer_coeffs);
       filtered_signal = filtered_signal(equalizer_length+2:end);
       filtered_signal = conv(filtered_signal, ones(1, 1)); % Convolution with rectangular pulse
       sampled_signal = filtered_signal(1:1:num_bits); % Sampling at time T
       
       % Hard decision decoding
       decoded_bits = real(sampled_signal) > 0;
       
       % Count bit errors
       bit_errors(equalizer_length, snr_idx) = sum(bits ~= decoded_bits);
   end
end

%% Compute Simulated and Theoretical BER
simulated_ber = bit_errors / num_bits; % Simulated BER
theoretical_ber = 0.5 * erfc(sqrt(10.^(snr_range/10))); % Theoretical BER for AWGN channel

%% Plotting
close all;

figure;
semilogy(snr_range, simulated_ber(1, :), 'bs-', 'LineWidth', 2);
hold on;
semilogy(snr_range, simulated_ber(2, :), 'gd-', 'LineWidth', 2);
semilogy(snr_range, simulated_ber(3, :), 'ks-', 'LineWidth', 2);
semilogy(snr_range, simulated_ber(4, :), 'mx-', 'LineWidth', 2);
axis([0 10 1e-3 0.5]);
grid on;
legend('Sim-3Tap', 'Sim-5Tap', 'Sim-7Tap', 'Sim-9Tap');
xlabel('Eb/No (dB)');
ylabel('Bit Error Rate');
title('Bit Error Probability Curve for BPSK in ISI with ZF Equalizer');

figure;
semilogy(snr_range, simulated_ber(1, :), 'bs-', 'LineWidth', 2);
hold on;
semilogy(snr_range, simulated_ber(2, :), 'gd-', 'LineWidth', 2);
semilogy(snr_range, simulated_ber(3, :), 'ks-', 'LineWidth', 2);
semilogy(snr_range, simulated_ber(4, :), 'mx-', 'LineWidth', 2);
semilogy(snr_range, theoretical_ber, 'rx-', 'LineWidth', 2);
axis([0 10 1e-3 0.5]);
grid on;
legend('Sim-3Tap', 'Sim-5Tap', 'Sim-7Tap', 'Sim-9Tap', 'AWGN');
xlabel('Eb/No (dB)');
ylabel('Bit Error Rate');
title('Bit Error Probability Curve for BPSK in ISI with ZF Equalizer');