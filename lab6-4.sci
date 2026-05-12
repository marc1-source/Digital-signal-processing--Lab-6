// EXERCISE 4

clc;
clear;
close;

// Frequency axis
w = linspace(-%pi, %pi, 1000);

// Fourier Transform
H = 1 ./ (1 ...
    + 0.1*exp(-%i*w) ...
    + 0.2*exp(-2*%i*w));

// Amplitude
Amp = abs(H);

// Phase
Phase = atan(imag(H), real(H));

// AMPLITUDE SPECTRUM

figure(1);

subplot(2,1,1);

plot2d(w, Amp, style=2);

xlabel("Frequency w (rad/sample)");
ylabel("|H(e^{jw})|");

title("Amplitude Spectrum");

xgrid();

// PHASE SPECTRUM

subplot(2,1,2);

plot2d(w, Phase, style=5);

xlabel("Frequency w (rad/sample)");
ylabel("Phase(H)");

title("Phase Spectrum");

xgrid();
