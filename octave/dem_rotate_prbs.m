%Dynamic element matching by rotating by prbs
function o = dem_rotate_prbs(bitmat)
	o = bitmat;
	nrows = rows(bitmat);
	rots = generate_prbs15_uint8(columns(bitmat));
	rot = 0;
	for i = 1:columns(bitmat)
		bits = bitmat(:,i)';
		rot = mod(rots(i), nrows);
		bits = circshift(bits, rot);
		o(:,i) = bits';
	end
end