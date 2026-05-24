load EEG_Blinking.mat

N=length(eeg1);
t=(0:N-1)/Fs;

figure(1);
plot(t, eeg1), xlabel('time'),ylabel('Amplitude'), title('Time Domain Analysis of Eeg1')

wn=256;
OVERLAP=200;
NFFT=256;
[pxxt,freqs]=pwelch(eeg1,wn,OVERLAP,NFFT,Fs,"onesided");
figure(2);
plot(freqs, 10*log10(pxxt))
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');
title('Power Spectral Density of Eeg1');
grid on;

[C, L]=wavedec(eeg1,4,'sym4');

A4=wrcoef('a', C, L, 'sym4', 4);
D4=wrcoef('d', C, L, 'sym4', 4);

figure(3);
subplot(3,1,1), plot(t, eeg1),title('Blinking Signal'), xlabel('time'), ylabel('Amplitude');
subplot(3,1,2), plot(t, A4), title('Approximation Coefficients A4'), xlabel('Time (s)'), ylabel('Amplitude');
subplot(3,1,3), plot(t, D4), title('Detail Coefficients D4'), xlabel('Time (s)'), ylabel('Amplitude');

eeg_cleaned = eeg1 - A4;

load("EEG_clean.mat");
figure(4);
subplot(2,1,1), plot(t, clean_eeg), title('Given Cleaned Eeg'), xlabel('time'), ylabel('Amplitude');
subplot(2,1,2), plot(t, eeg_cleaned), title('Denoised Eeg'), xlabel('time'), ylabel('Amplitude');

error_signal=abs(clean_eeg-eeg_cleaned);
SSE = sum(error_signal.^2);
fprintf('Total Squared Error (SSE): %g\n', SSE);
mse=SSE/numel(clean_eeg);
fprintf('Mean Squared Error (MSE): %.3f', mse);
RMSE=sqrt(mse);
fprintf('Rooted Mean Squared Error (MSE): %.3f', RMSE);

%I notice that the error is 6.4 amplitude units, proving that the
%reconstruction was successful