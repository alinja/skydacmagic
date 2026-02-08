function [sfdr snr] = calc_snr(f, oversample)
	%TODO
	window_bw = 10;
	dc_cut = window_bw;
	[m pos] = max(f);
	if pos <= window_bw
		pos = window_bw + 1;
	endif
	signal_low = pos-window_bw;
	signal_hi = pos+window_bw;
	nyquist_point = length(f)/oversample/2;

	sig_rms = 0;
	noise_rms = 0;
	peak_sig = 0;
	peak_spur = 0;
	for i = dc_cut:signal_low-1
		f_rms = 10^(f(i)/20);
		noise_rms += f_rms^2;
		if f_rms > peak_spur
			peak_spur = f_rms;
		endif
	endfor
	for i = signal_low:signal_hi
		f_rms = 10^(f(i)/20);
		sig_rms += f_rms^2;
		if f_rms > peak_sig
			peak_sig = f_rms;
		endif
	endfor
	for i = signal_hi+1:nyquist_point
		f_rms = 10^(f(i)/20);
		noise_rms += f_rms^2;
		if f_rms > peak_spur
			peak_spur = f_rms;
		endif
	endfor

	sig_db = 10*log10(sig_rms)
	noise_db = 10*log10(noise_rms)
	peak_sig__db = 20*log10(peak_sig)
	spur_db = 20*log10(peak_spur)

	snr = sig_db - noise_db;
	sfdr = peak_sig__db - spur_db;
end