function o = get_bits_int(val, bit, wid)
	val = floor(val/2^bit);
	o = mod(val, 2^wid);
end