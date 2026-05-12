// EXERCISE 5
// x(n) = 0.5^n u(n)
// h(n) = δ(n) + δ(n-1)


clc;
clear;
close;

// Time index

n = 0:20;

// Input signal x(n)

x = (0.5).^n;

// Impulse response h(n)

h = zeros(n);
h(1) = 1;   // δ(n)
h(2) = 1;   // δ(n-1)

// Output y(n)

y = conv(x, h);

// new time index for y
ny = 0:length(y)-1;

// Plot signals


figure(1);

// x(n)
subplot(3,1,1);
plot2d3(n, x);
xtitle("Input signal x(n)", "n", "x(n)");
xgrid();

// h(n)
subplot(3,1,2);
plot2d3(0:1, [1 1]);
xtitle("Impulse response h(n)", "n", "h(n)");
xgrid();

// y(n)
subplot(3,1,3);
plot2d3(ny, y);
xtitle("Output signal y(n)", "n", "y(n)");
xgrid();

// Frequency response using DTFT


w = linspace(-%pi, %pi, 1000);

// X(w)
X = 1 ./ (1 - 0.5 * exp(-%i*w));

// H(w)
H = 1 + exp(-%i*w);

// Y(w)
Y = X .* H;

// Amplitude spectrum

Amp = abs(Y);
// Phase spectrum

Phase = atan(imag(Y), real(Y));

// Plot spectra

figure(2);

// Amplitude
subplot(2,1,1);
plot(w, Amp);
xtitle("Amplitude Spectrum |Y(e^{jw})|", "w", "|Y|");
xgrid();

// Phase
subplot(2,1,2);
plot(w, Phase);
xtitle("Phase Spectrum ∠Y(e^{jw})", "w", "Phase");
xgrid();
