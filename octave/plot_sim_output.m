clear all;

sample_period=1.007e-9;
oversample=400;
sample_rate=1/sample_period*oversample;


figure(1);
hold off;
[t,d]=read_ngspice_output("../spice/outputv.txt", sample_rate); 
d=d/length(d)/0.05*2;
f=20*log10(abs(fft(d.*blackman(length(d)))));
x=(1:length(f))/length(f)*oversample;
plot(x, f);

hold on;
[t,d]=read_ngspice_output("../spice/outputv2.txt", sample_rate); 
d=d/length(d)/0.05*2;
f=20*log10(abs(fft(d.*blackman(length(d)))));
plot(x, f);
[sfdr snr] = calc_snr(f, oversample)

grid on;
axis([0 2 -100 0]);
xlabel('f/fs');
legend( 'Viout', 'Vfout');
