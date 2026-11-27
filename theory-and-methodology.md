# Theory and Methodology

## 1. Message signal
The simulation uses a single-tone message signal:

\[
m(t)=A_m\cos(2\pi f_m t)
\]

## 2. Carrier signal
The carrier is a higher-frequency sinusoid:

\[
c(t)=A_c\cos(2\pi f_c t)
\]

## 3. AM modulation
The carrier amplitude is varied by the normalized message:

\[
s_{AM}(t)=A_c\left[1+\mu\frac{m(t)}{A_m}\right]\cos(2\pi f_ct)
\]

The selected modulation index is 0.7, so the conventional AM waveform is not overmodulated.

## 4. FM modulation
The message is integrated and added to the carrier phase:

\[
s_{FM}(t)=A_c\cos\left(2\pi f_ct+2\pi k_f\int_0^t m(\tau)d\tau\right)
\]

For a sinusoidal message, `beta = kf*Am/fm`.

## 5. AM demodulation
The analytic signal is formed using the Hilbert transform. Its magnitude gives the AM envelope. The carrier envelope level is removed and the result is scaled to recover the message.

## 6. FM demodulation
The analytic signal phase is unwrapped and differentiated. Instantaneous frequency is:

\[
f_i(t)=\frac{1}{2\pi}\frac{d\phi(t)}{dt}
\]

The message is recovered using:

\[
\hat m(t)=\frac{f_i(t)-f_c}{k_f}
\]

## 7. Performance comparison
The original and recovered waveforms are plotted together. Mean squared error (MSE) is calculated to quantify their difference.

## 8. Spectrum
The FFT is used to display one-sided magnitude spectra for the message, AM waveform, and FM waveform.
