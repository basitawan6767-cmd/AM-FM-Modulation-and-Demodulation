# AM and FM Modulation and Demodulation using MATLAB

A MATLAB simulation of analog communication systems. The project generates a message signal and carrier, performs Amplitude Modulation (AM) and Frequency Modulation (FM), demodulates both signals, compares the recovered signals with the original message, and analyzes frequency spectra using the Fast Fourier Transform (FFT).

## Project objectives

- Generate a sinusoidal message signal.
- Generate a high-frequency carrier signal.
- Implement conventional AM.
- Implement FM using numerical integration of the message.
- Recover the message from AM using envelope detection.
- Recover the message from FM using instantaneous phase differentiation.
- Compare original and recovered message signals.
- Plot one-sided magnitude spectra.
- Calculate mean squared error (MSE) for signal recovery.

## Repository structure

```text
AM-FM-Modulation-and-Demodulation/
│
├── src/
│   └── am_fm_simulation.m
│
├── docs/
│   └── theory-and-methodology.md
│
├── results/
│   └── .gitkeep
│
├── .gitignore
├── LICENSE
└── README.md
```

## Requirements

- MATLAB (R2019b or later recommended)
- Signal Processing Toolbox (`hilbert` is used for analytic-signal/envelope processing)

Check whether the toolbox is installed by running:

```matlab
ver
```

## How to run

1. Download or clone this repository.
2. Open MATLAB.
3. Set the MATLAB Current Folder to the repository folder.
4. Open `src/am_fm_simulation.m`.
5. Press **Run**, or execute:

```matlab
run('src/am_fm_simulation.m')
```

The script opens four figure windows:
1. Message and carrier signals.
2. AM modulation and demodulation.
3. FM modulation and demodulation.
4. Message, AM, and FM frequency spectra.

The Command Window also displays the AM and FM mean squared recovery errors.

## Simulation parameters

| Parameter | Symbol | Default value |
|---|---:|---:|
| Message amplitude | Am | 1 V |
| Carrier amplitude | Ac | 1 V |
| Message frequency | fm | 100 Hz |
| Carrier frequency | fc | 1000 Hz |
| Sampling frequency | fs | 100,000 Hz |
| AM modulation index | μ | 0.7 |
| FM modulation index | β | 5 |
| Duration | T | 0.05 s |

You can change these values in the **Simulation Parameters** section of the MATLAB script.

## Theory

### Amplitude Modulation

In AM, the carrier amplitude varies in accordance with the message signal:

\[
s_{AM}(t)=A_c\left[1+\mu\frac{m(t)}{A_m}\right]\cos(2\pi f_ct)
\]

where `μ` is the AM modulation index. For conventional AM without overmodulation, use `0 < μ ≤ 1`.

### Frequency Modulation

In FM, the instantaneous frequency varies with the message signal:

\[
s_{FM}(t)=A_c\cos\left(2\pi f_ct+2\pi k_f\int_0^t m(\tau)d\tau\right)
\]

For a single-tone message, the modulation index is:

\[
\beta=\frac{\Delta f}{f_m}=\frac{k_f A_m}{f_m}
\]

### Demodulation

- **AM:** The magnitude of the analytic signal provides the envelope. Removing the carrier's DC envelope level and scaling recovers the message.
- **FM:** The derivative of the unwrapped instantaneous phase gives instantaneous frequency. Subtracting the carrier frequency and dividing by `kf` recovers the message.

### Frequency-domain analysis

The FFT converts each time-domain signal into its frequency-domain representation. The message spectrum shows the message-frequency component. The AM spectrum contains the carrier and sidebands. The FM spectrum contains the carrier and multiple sideband components.

## Results and interpretation

The original and recovered message waveforms should closely overlap after demodulation. Small numerical differences can occur because the simulation uses discrete-time integration and differentiation.

The MSE values provide a numerical measure of the difference:

\[
MSE=\frac{1}{N}\sum_{n=1}^{N}(m[n]-\hat m[n])^2
\]

A lower MSE indicates closer recovery.

Run the MATLAB script on your own system and save your actual plots in the `results/` folder if you want to include simulation screenshots in the repository.

## Future improvements

- Add Additive White Gaussian Noise (AWGN).
- Compare AM and FM under different Signal-to-Noise Ratio (SNR) values.
- Implement synchronous AM detection.
- Compare different FM modulation indices.
- Calculate and compare Bit/Signal quality metrics such as SNR and MSE.
- Add support for audio message signals.

## Author

Abdul Basit Awan  
Electrical Engineering Student  
Communication Systems | Signal Processing | MATLAB

## License

This project is distributed under the MIT License. See [LICENSE](LICENSE).
