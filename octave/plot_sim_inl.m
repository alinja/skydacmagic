%analyze saw input
clear all;

sample_period=1e-9;
oversample=8;
sample_rate=1/sample_period*oversample;
drop=8;
bitsmax=2^10;
skip=1;
len=bitsmax/skip;

[t,d]=read_ngspice_output("../spice/outputv2.txt", sample_rate); 
d=d(oversample-1:oversample:end);
d=d(1+drop:len+drop);
d=d/(max(d)-min(d))*(bitsmax-1);
a=polyfit(1:len, d, 1)
ref=(1:len)*a(1)+a(2);
inl=d-ref';
%d=d-sum(d)/length(d);

dnl=(d(2:len)-d(1:len-1))-skip;
dnl=[0 dnl'];

figure(2);
subplot(2,1,1);
stem(dnl);
title('DNL (LSB)');

subplot(2,1,2);
stem(inl);
title('INL (LSB)');
