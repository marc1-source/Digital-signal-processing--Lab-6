// EXERCISE 3

clc;
clear;
close;
//(a)
// x1(n) = (0.1)^n u(n)
// DTFT:
// X1(e^jw) = 1 / (1 - 0.1*exp(-j*w))


// Frequency axis
w = linspace(-%pi, %pi, 1000);

// DTFT of x1
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));

// Amplitude spectrum
Amp1 = abs(X1);

// Phase spectrum
Phase1 = atan(imag(X1), real(X1));

// Plot amplitude spectrum

figure(1);

subplot(2,1,1);
plot(w, Amp1, 'b', 'LineWidth', 2);

xtitle("Amplitude Spectrum of x1(n) = (0.1)^n u(n)", ...
       "Frequency \omega (rad/sample)", ...
       "|X1(e^{j\omega})|");

xgrid();

// Plot phase spectrum
subplot(2,1,2);
plot(w, Phase1, 'r', 'LineWidth', 2);

xtitle("Phase Spectrum of x1(n)", ...
       "Frequency \omega (rad/sample)", ...
       "Phase(X1)");

xgrid();

//(b)
// x2(n) = δ(n)+δ(n-1)+δ(n-2)+δ(n-3)
// DTFT:
// X2(e^jw) = 1 + e^(-jw) + e^(-j2w) + e^(-j3w)

// DTFT of x2
X2 = 1 ...
    + exp(-%i*w) ...
    + exp(-2*%i*w) ...
    + exp(-3*%i*w);

// Amplitude spectrum
Amp2 = abs(X2);

// Phase spectrum
Phase2 = atan(imag(X2), real(X2));

// Plot amplitude spectrum

figure(2);

subplot(2,1,1);
plot(w, Amp2, 'b', 'LineWidth', 2);

xtitle("Amplitude Spectrum of x2(n)", ...
       "Frequency \omega (rad/sample)", ...
       "|X2(e^{j\omega})|");

xgrid();

// Plot phase spectrum
subplot(2,1,2);
plot(w, Phase2, 'r', 'LineWidth', 2);

xtitle("Phase Spectrum of x2(n)", ...
       "Frequency \omega (rad/sample)", ...
       "Phase(X2)");

xgrid();
