function o = intvec_to_bit_matrix(a, nbits)
	div = 1;
	o = zeros(nbits, length(a));
	for j = 1:nbits
		o(j,:) = mod(floor(a/div),2);
		div = div*2;
	end
end