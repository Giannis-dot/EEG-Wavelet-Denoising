# EEG Blink Artifact Removal using Wavelet Transform 🧠⚡

This digital signal processing (DSP) project demonstrates the power of the Discrete Wavelet Transform (DWT) in biomedical signal processing. The goal is to remove low-frequency ocular artifacts (eye blinks) from an Electroencephalogram (EEG) signal without using traditional lossy filtering methods, thus preserving the natural brainwave frequencies.

## 📝 Problem Statement
Traditional IIR/FIR lowpass or highpass filters are insufficient for this problem because eye blinks share overlapping frequency bands with actual brain activity. Using a standard filter would cause permanent loss of critical EEG data across the entire timeline. 

## 🛠️ The Wavelet Solution (Methodology)
Instead of filtering, we utilize Wavelet Decomposition to separate the signal into multi-resolution components:
1. **Time & Frequency Analysis:** Initial observation of the raw EEG and its Power Spectral Density (PSD) using Welch's method.
2. **Wavelet Decomposition:** The corrupted signal is decomposed using a `sym4` (Symlet 4) wavelet at **Level 4**.
3. **Artifact Isolation:** The ocular artifacts (blinks), being large-amplitude and slow-moving, are isolated almost perfectly within the Approximation Coefficients (`A4`).
4. **Baseline Wander Removal:** Instead of global thresholding, the `A4` component is directly subtracted from the original signal, leaving the high-frequency brainwave details (Detail Coefficients) entirely intact.

## 📊 Results & Evaluation
* **Visual Confirmation:** The reconstructed signal completely eliminates the massive 200+ amplitude spikes caused by blinking.
* **Quantitative Error Metric:** The Total Squared Error (SSE) compared to an ideal artifact-free ground-truth signal yields a Root Mean Square Error (RMSE) of roughly ~6.4 amplitude units, proving the extremely high fidelity of the reconstruction.
