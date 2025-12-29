%analyze saw input
clear all;

sample_period=1e-9;
oversample=8;
sample_rate=1/sample_period*oversample;
skip=1;
len=1024/skip;

[t,d]=read_ngspice_output("../spice/outputv2.txt", sample_rate); 
d=d(oversample-1:oversample:end);
d=d(1:len);
d=d/(max(d)-min(d))*1023;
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
